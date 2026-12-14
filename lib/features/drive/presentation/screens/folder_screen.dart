import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_text.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/common_widgets.dart';
import 'package:tele_drive/services/compression/folder_compression_service.dart';
import '../../domain/entities/drive_file.dart';
import '../providers/drive_provider.dart';
import '../widgets/compression_progress_dialog.dart';
import '../widgets/file_grid_item.dart';
import '../widgets/file_list_item.dart';
import '../widgets/upload_options_sheet.dart';
import '../widgets/upload_progress_card.dart';

class FolderScreen extends ConsumerStatefulWidget {
  final String folderId;
  final String folderName;
  const FolderScreen(
      {super.key, required this.folderId, required this.folderName});

  @override
  ConsumerState<FolderScreen> createState() => _FolderScreenState();
}

class _FolderScreenState extends ConsumerState<FolderScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(driveProvider.notifier).loadFiles(folderId: widget.folderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final driveState = ref.watch(driveProvider);
    final files = driveState.filteredFiles;
    final folderTasks = ref
        .watch(uploadProvider)
        .tasks
        .where((task) => task.folderId == widget.folderId && !task.isComplete)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.folderName),
        leading: BackButton(onPressed: () => context.pop()),
        actions: [
          IconButton(
            icon: Icon(driveState.viewMode == ViewMode.grid
                ? Icons.view_list_rounded
                : Icons.grid_view_rounded),
            onPressed: () => ref.read(driveProvider.notifier).toggleViewMode(),
          ),
        ],
      ),
      body: Column(
        children: [
          if (folderTasks.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 180),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: UploadProgressCard(
                  tasks: folderTasks,
                  onDismissFailure:
                      ref.read(uploadProvider.notifier).dismissFailure,
                ),
              ),
            ),
          Expanded(
              child: driveState.isLoadingFiles
                  ? LoadingView(message: AppText.of(context).loadingFiles)
                  : files.isEmpty
                      ? EmptyState(
                          icon: Icons.folder_open_rounded,
                          title: AppText.of(context).folderIsEmpty,
                          subtitle:
                              '${AppText.of(context).uploadFilesToFolder}${widget.folderName}',
                          actionLabel: AppText.of(context).upload,
                          onAction: _showUploadOptions,
                        )
                      : driveState.viewMode == ViewMode.grid
                          ? Padding(
                              padding: const EdgeInsets.all(16),
                              child: GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.85,
                                ),
                                itemCount: files.length,
                                itemBuilder: (_, i) => FileGridItem(
                                  file: files[i],
                                  isSelectionMode: false,
                                  isSelected: false,
                                  onTap: () {},
                                  onLongPress: () {},
                                  onDelete: () => ref
                                      .read(driveProvider.notifier)
                                      .deleteFile(files[i]),
                                  onDownload: () => _downloadFile(files[i]),
                                  onShare: () => _shareFile(files[i]),
                                ),
                              ),
                            )
                          : ListView.builder(
                              itemCount: files.length,
                              itemBuilder: (_, i) => FileListItem(
                                file: files[i],
                                isSelectionMode: false,
                                isSelected: false,
                                onTap: () {},
                                onLongPress: () {},
                                onDelete: () => ref
                                    .read(driveProvider.notifier)
                                    .deleteFile(files[i]),
                                onDownload: () => _downloadFile(files[i]),
                                onShare: () => _shareFile(files[i]),
                              ),
                            )),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showUploadOptions,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.upload_rounded),
        label: Text(AppText.of(context).upload),
        elevation: 4,
      ),
    );
  }

  void _showUploadOptions() {
    UploadOptionsSheet.show(
      context: context,
      onUploadFiles: _pickAndUploadFiles,
      onUploadFolder: _pickAndUploadFolder,
    );
  }

  Future<void> _pickAndUploadFiles() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result == null || result.files.isEmpty) return;
    if (!mounted) return;

    if (result.files.length > AppConstants.maxUploadBatchCount) {
      _showErrorDialog(
        AppText.of(context).tooManyFilesSelectedTitle,
        AppText.of(context).tooManyFilesSelectedContent,
      );
      return;
    }

    final tooLargeFiles = result.files
        .where((f) => f.size > AppConstants.maxUploadSizeBytes)
        .toList();
    if (tooLargeFiles.isNotEmpty) {
      final names = tooLargeFiles.map((f) => f.name).join(', ');
      _showErrorDialog(
        AppText.of(context).fileSizeExceededTitle,
        AppText.of(context).fileSizeExceededMultiple(names),
      );
      return;
    }

    for (final file in result.files) {
      if (file.path != null) {
        ref.read(uploadProvider.notifier).uploadFile(
              localPath: file.path!,
              fileName: file.name,
              folderId: widget.folderId,
            );
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppText.of(context).uploadingCount(result.files.length),
        ),
      ),
    );
  }

  Future<void> _pickAndUploadFolder() async {
    try {
      final compression = FolderCompressionService.instance;
      final android = Platform.isAndroid;
      final selection = android
          ? await compression.pickAndroidFolder()
          : await FilePicker.platform.getDirectoryPath();
      if (selection == null || selection.isEmpty || !mounted) return;
      final folderName = android ? selection : p.basename(selection);

      final navigator = Navigator.of(context, rootNavigator: true);
      final progressRoute = DialogRoute<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => CompressionProgressDialog(folderName: folderName),
      );
      unawaited(navigator.push<void>(progressRoute));

      CompressedFolderResult result;
      try {
        result = android
            ? await compression.compressAndroidFolder()
            : await compression.compressDirectory(directoryPath: selection);
      } finally {
        if (navigator.mounted && progressRoute.isActive) {
          navigator.removeRoute(progressRoute);
        }
      }

      if (!mounted) return;

      if (result.compressedSizeBytes > AppConstants.maxUploadSizeBytes) {
        _showErrorDialog(
          AppText.of(context).fileSizeExceededTitle,
          AppText.of(context).fileSizeExceededSingle(result.zipFileName),
        );
        await FolderCompressionService.instance.deleteTempZip(result.zipPath);
        return;
      }

      ref.read(uploadProvider.notifier).uploadFile(
            localPath: result.zipPath,
            fileName: result.zipFileName,
            folderId: widget.folderId,
          );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppText.of(context).uploadingCount(1),
          ),
        ),
      );
    } on StoragePermissionException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message),
        ),
      );
    } on EmptyFolderException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppText.of(context).folderEmpty)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(AppText.of(context).tr(
                'Failed to compress folder: $e',
                'Não foi possível compactar a pasta.'))),
      );
    }
  }

  void _showErrorDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppText.of(context).ok),
          ),
        ],
      ),
    );
  }

  Future<void> _downloadFile(DriveFile file) async {
    try {
      await ref.read(driveRepositoryProvider).downloadFile(file: file);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text('${file.name} ${AppText.of(context).downloadedSnack}')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${AppText.of(context).downloadFailed}$e')),
      );
    }
  }

  Future<void> _shareFile(DriveFile file) async {
    var path = file.localPath;
    if (path == null || path.isEmpty || !File(path).existsSync()) {
      try {
        path = await ref.read(driveRepositoryProvider).downloadFile(file: file);
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppText.of(context).shareFailed}$e')),
        );
        return;
      }
    }
    await SharePlus.instance
        .share(ShareParams(files: [XFile(path)], text: file.name));
  }
}
