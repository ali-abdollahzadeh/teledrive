package dev.aliabdollahzadeh.teledrive

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FilterOutputStream
import java.io.IOException
import java.io.OutputStream
import java.util.UUID
import java.util.zip.ZipEntry
import java.util.zip.ZipOutputStream

/** Stream a user-selected document tree into a private, temporary ZIP. */
internal class FolderTreeBridge(private val activity: Activity) {
    companion object {
        const val CHANNEL = "dev.aliabdollahzadeh.teledrive/folder_tree"
        const val REQUEST = 47912
        private const val MAX_ZIP_SIZE = 2L * 1024 * 1024 * 1024
    }

    private data class Child(val id: String, val name: String, val mime: String)
    private var pendingPick: MethodChannel.Result? = null
    private var selection: Pair<Uri, String>? = null
    private val resolver get() = activity.contentResolver

    fun onCall(call: io.flutter.plugin.common.MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "pick" -> {
                if (pendingPick != null) {
                    result.error("busy", "A folder picker is already open.", null)
                    return
                }
                selection = null
                pendingPick = result
                try {
                    activity.startActivityForResult(
                        Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
                            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION),
                        REQUEST
                    )
                } catch (_: Exception) {
                    pendingPick = null
                    result.error("picker", "No system folder picker is available.", null)
                }
            }
            "compress" -> {
                val picked = selection
                selection = null
                if (picked == null) {
                    result.error("missing_folder", "Choose a folder first.", null)
                    return
                }
                Thread {
                    try {
                        val metadata = compressTree(picked.first, picked.second)
                        activity.runOnUiThread { result.success(metadata) }
                    } catch (e: Exception) {
                        val code = when (e) {
                            is EmptySelection -> "empty_folder"
                            is ArchiveLimit -> "archive_too_large"
                            else -> "compression_failed"
                        }
                        activity.runOnUiThread { result.error(code, e.message ?: "Folder compression failed.", null) }
                    }
                }.start()
            }
            else -> result.notImplemented()
        }
    }

    fun onPickerResult(resultCode: Int, data: Intent?) {
        val result = pendingPick ?: return
        pendingPick = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return
        }
        try {
            val root = DocumentsContract.getTreeDocumentId(uri)
            val rootUri = DocumentsContract.buildDocumentUriUsingTree(uri, root)
            val displayName = resolver.query(rootUri, arrayOf(Document.COLUMN_DISPLAY_NAME), null, null, null)
                ?.use { cursor -> if (cursor.moveToFirst()) cursor.getString(0) else null }
            val name = cleanName(displayName ?: "Folder")
            selection = uri to name
            result.success(name)
        } catch (_: Exception) {
            result.error("folder_access", "Could not read the selected folder.", null)
        }
    }

    private fun cleanName(input: String): String {
        val sanitized = input.replace(Regex("[\\\\/:*?\"<>|\\p{Cntrl}]"), "_").trim()
        return if (sanitized.isEmpty() || sanitized == "." || sanitized == "..") "_" else sanitized
    }

    private fun children(tree: Uri, id: String): List<Child> {
        val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(tree, id)
        val projection = arrayOf(Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE)
        return resolver.query(childrenUri, projection, null, null, null)?.use { cursor ->
            buildList {
                while (cursor.moveToNext()) {
                    add(Child(cursor.getString(0), cursor.getString(1), cursor.getString(2)))
                }
            }
        } ?: throw IOException("Could not read the selected folder.")
    }

    private fun compressTree(tree: Uri, folderName: String): Map<String, Any> {
        val cache = File(activity.cacheDir, "folder_uploads")
        if (!cache.isDirectory && !cache.mkdirs()) throw IOException("Cannot create the temporary upload folder.")
        val zipName = if (folderName.endsWith(".zip", ignoreCase = true)) folderName else "$folderName.zip"
        val output = File(cache, "${UUID.randomUUID()}-$zipName")
        val root = DocumentsContract.getTreeDocumentId(tree)
        val ancestry = mutableSetOf(root)
        val entryPaths = mutableSetOf<String>()
        var files = 0
        var bytes = 0L
        val buffer = ByteArray(64 * 1024)
        try {
            ZipOutputStream(LimitedOutput(output.outputStream().buffered())).use { zip ->
                fun visit(id: String, prefix: String, depth: Int) {
                    if (depth > 64) throw IOException("The selected folder is nested too deeply.")
                    for (child in children(tree, id)) {
                        if (child.name == ".DS_Store" || child.name == "Thumbs.db") continue
                        val path = "$prefix${cleanName(child.name)}"
                        if (!entryPaths.add(path)) throw IOException("The selected folder contains duplicate file names.")
                        if (child.mime == Document.MIME_TYPE_DIR) {
                            if (!ancestry.add(child.id)) throw IOException("The selected folder contains a directory cycle.")
                            try {
                                visit(child.id, "$path/", depth + 1)
                            } finally {
                                ancestry.remove(child.id)
                            }
                        } else {
                            val document = DocumentsContract.buildDocumentUriUsingTree(tree, child.id)
                            val stream = resolver.openInputStream(document)
                                ?: throw IOException("Could not read a file in the selected folder.")
                            stream.use { input ->
                                zip.putNextEntry(ZipEntry(path))
                                while (true) {
                                    val count = input.read(buffer)
                                    if (count < 0) break
                                    zip.write(buffer, 0, count)
                                    bytes += count
                                }
                                zip.closeEntry()
                            }
                            files++
                        }
                    }
                }
                visit(root, "", 0)
                if (files == 0) throw EmptySelection()
            }
            return mapOf(
                "zipPath" to output.absolutePath, "zipFileName" to zipName,
                "totalFiles" to files, "uncompressedSizeBytes" to bytes,
                "compressedSizeBytes" to output.length()
            )
        } catch (e: Exception) {
            output.delete()
            throw e
        }
    }

    private class EmptySelection : IOException("The folder contains no files to upload.")
    private class ArchiveLimit : IOException("The compressed folder exceeds 2 GB.")
    private class LimitedOutput(out: OutputStream) : FilterOutputStream(out) {
        private var size = 0L
        override fun write(value: Int) {
            if (size >= MAX_ZIP_SIZE) throw ArchiveLimit()
            out.write(value)
            size++
        }
        override fun write(bytes: ByteArray, offset: Int, count: Int) {
            if (size + count > MAX_ZIP_SIZE) throw ArchiveLimit()
            out.write(bytes, offset, count)
            size += count
        }
    }
}
