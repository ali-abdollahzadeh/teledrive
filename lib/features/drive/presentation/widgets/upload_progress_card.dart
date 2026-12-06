import 'package:flutter/material.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/drive_provider.dart';

bool uploadStatusIsUnknown(UploadTask task) =>
    task.error?.contains('UPLOAD_STATUS_UNKNOWN') ?? false;

String uploadTaskIssue(BuildContext context, UploadTask task) {
  final strings = AppText.of(context);
  if (uploadStatusIsUnknown(task)) {
    return strings.tr(
      'Telegram did not confirm the upload. Check the destination before sending again.',
      'O Telegram não confirmou o envio. Confira o destino antes de enviar novamente.',
    );
  }
  if (task.error?.contains(AppText.fileExceedsTelegramLimit) ?? false) {
    return strings.fileExceedsTelegramLimit;
  }
  if (task.error?.contains('UPLOAD_FILE_UNREADABLE') ?? false) {
    return strings.tr('Cannot read this file. Select it again.',
        'Não foi possível ler o arquivo. Selecione-o novamente.');
  }
  return strings.tr('Upload failed', 'Falha no envio');
}

class UploadProgressCard extends StatelessWidget {
  final List<UploadTask> tasks;
  final ValueChanged<String> onDismissFailure;

  const UploadProgressCard({
    super.key,
    required this.tasks,
    required this.onDismissFailure,
  });

  @override
  Widget build(BuildContext context) {
    final active = tasks.where((t) => !t.isComplete && !t.hasError).toList();
    final failed = tasks.where((t) => t.hasError).toList();
    if (active.isEmpty && failed.isEmpty) return const SizedBox.shrink();
    final strings = AppText.of(context);

    return Container(
      padding: AppSpacing.allSM,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: AppRadius.mdBR,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (active.isNotEmpty)
            Text(
              strings.uploadingCount(active.length),
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: AppColors.primary),
            ),
          for (final task in active)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.fileName,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: task.progress > 0 ? task.progress : null,
                    minHeight: 4,
                    semanticsLabel: strings.tr(
                      'Waiting for Telegram confirmation',
                      'Aguardando confirmação do Telegram',
                    ),
                  ),
                ],
              ),
            ),
          for (final task in failed)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: Icon(
                uploadStatusIsUnknown(task)
                    ? Icons.help_outline_rounded
                    : Icons.error_outline_rounded,
                color: AppColors.error,
              ),
              title: Text(task.fileName,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(uploadTaskIssue(context, task)),
              trailing: IconButton(
                tooltip: strings.tr(
                    'Dismiss upload notice', 'Dispensar aviso de envio'),
                onPressed: () => onDismissFailure(task.id),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
        ],
      ),
    );
  }
}
