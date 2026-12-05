package dev.aliabdollahzadeh.teledrive

import android.content.Intent
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private lateinit var plugin: TelegramPlugin
    private lateinit var folderTree: FolderTreeBridge

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        plugin = TelegramPlugin(applicationContext)
        folderTree = FolderTreeBridge(this)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, FolderTreeBridge.CHANNEL)
            .setMethodCallHandler(folderTree::onCall)

        // Register method channel (Flutter → Kotlin calls)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            TelegramPlugin.METHOD_CHANNEL
        ).setMethodCallHandler(plugin)

        // Register event channel (Kotlin → Flutter push updates)
        EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            TelegramPlugin.EVENT_CHANNEL
        ).setStreamHandler(plugin)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == FolderTreeBridge.REQUEST && ::folderTree.isInitialized) {
            folderTree.onPickerResult(resultCode, data)
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        if (::plugin.isInitialized) {
            plugin.onCancel(null)
        }
    }
}
