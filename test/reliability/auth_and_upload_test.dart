import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tele_drive/core/constants/app_text.dart';
import 'package:tele_drive/features/auth/domain/repositories/auth_repository.dart';
import 'package:tele_drive/features/auth/presentation/providers/auth_provider.dart';
import 'package:tele_drive/features/auth/presentation/screens/code_verification_screen.dart';
import 'package:tele_drive/features/drive/data/repositories/drive_repository_impl.dart';
import 'package:tele_drive/features/drive/domain/entities/drive_file.dart';
import 'package:tele_drive/features/drive/domain/entities/drive_folder.dart';
import 'package:tele_drive/features/drive/domain/repositories/drive_repository.dart';
import 'package:tele_drive/features/drive/presentation/providers/drive_provider.dart';
import 'package:tele_drive/features/drive/presentation/widgets/upload_progress_card.dart';

class _Auth implements AuthRepository {
  _Auth(this.initial);
  final AuthCodeDelivery initial;
  final resendResult = Completer<AuthCodeDelivery>();
  int resendCalls = 0;

  @override
  Future<AuthCodeDelivery> sendCode({required String phone}) async => initial;

  @override
  Future<AuthCodeDelivery> resendCode() {
    resendCalls++;
    return resendResult.future;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _file = DriveFile(
  id: '32',
  telegramMessageId: '981467',
  folderId: '42',
  name: 'photo.jpg',
  type: DriveFileType.image,
  size: 12,
  uploadedAt: DateTime(2026),
);

class _Drive implements DriveRepository {
  final pending = <Completer<DriveFile>>[];

  @override
  Future<DriveFile> uploadFile({
    required String localPath,
    required String fileName,
    required String folderId,
    void Function(double progress)? onProgress,
  }) {
    final completer = Completer<DriveFile>();
    pending.add(completer);
    onProgress?.call(1);
    return completer.future;
  }

  @override
  Future<List<DriveFile>> getFiles({String? folderId}) async => [_file];

  @override
  Future<List<DriveFolder>> getFolders() async => [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('server says when or whether the user may request another code',
      () async {
    final notAvailable = _Auth(const AuthCodeDelivery(type: ''));
    final waiting = _Auth(AuthCodeDelivery(
      type: '',
      resendAt: DateTime.now().add(const Duration(minutes: 2)),
    ));
    for (final repo in [notAvailable, waiting]) {
      final auth = AuthNotifier(repo);
      await auth.sendCode(phone: '+15555550100');
      expect(await auth.resendCode(), isFalse);
      expect(repo.resendCalls, 0);
      auth.dispose();
    }
  });

  test(
      'resend calls the repository once and applies the new Telegram challenge',
      () async {
    final repo = _Auth(AuthCodeDelivery(
      type: 'AuthenticationCodeTypeTelegramMessage',
      resendAt: DateTime.now().subtract(const Duration(seconds: 1)),
    ));
    final auth = AuthNotifier(repo);
    addTearDown(auth.dispose);
    await auth.sendCode(phone: '+15555550100');
    final sending = auth.resendCode();
    expect(auth.state.step, AuthStep.resendingCode);
    expect(await auth.resendCode(), isFalse);
    expect(repo.resendCalls, 1);
    const next = AuthCodeDelivery(type: 'AuthenticationCodeTypeSms');
    repo.resendResult.complete(next);
    expect(await sending, isTrue);
    expect(auth.state.step, AuthStep.codeSent);
    expect(auth.state.codeDelivery, same(next));
  });

  test('a rejected resend leaves the challenge available with an error',
      () async {
    final repo = _Auth(AuthCodeDelivery(
      type: '',
      resendAt: DateTime.now().subtract(const Duration(seconds: 1)),
    ));
    final auth = AuthNotifier(repo);
    addTearDown(auth.dispose);
    await auth.sendCode(phone: '+15555550100');
    final sending = auth.resendCode();
    repo.resendResult.completeError(Exception('RESEND_UNAVAILABLE'));
    expect(await sending, isFalse);
    expect(auth.state.step, AuthStep.codeSent);
    expect(auth.state.error, 'RESEND_UNAVAILABLE');
  });

  testWidgets(
      'resend button requests a new code and uses the returned delivery hint',
      (tester) async {
    final repo = _Auth(AuthCodeDelivery(
      type: 'AuthenticationCodeTypeTelegramMessage',
      resendAt: DateTime.now().subtract(const Duration(seconds: 1)),
    ));
    final container = ProviderContainer(
        overrides: [authRepositoryProvider.overrideWithValue(repo)]);
    addTearDown(container.dispose);
    await container.read(authProvider.notifier).sendCode(phone: '+15555550100');
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(
          home: CodeVerificationScreen(phoneNumber: '+15555550100')),
    ));
    await tester.tap(find.text('Resend'));
    await tester.pump();
    expect(repo.resendCalls, 1);
    repo.resendResult
        .complete(const AuthCodeDelivery(type: 'AuthenticationCodeTypeSms'));
    await tester.pump();
    expect(
        find.textContaining('Check the SMS on this number.'), findsOneWidget);
    expect(find.text('Resend'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test(
      'uploads stay in-progress until confirmed and keep unknown results visible',
      () async {
    final repo = _Drive();
    final container = ProviderContainer(
        overrides: [driveRepositoryProvider.overrideWithValue(repo)]);
    addTearDown(container.dispose);
    final notifier = container.read(uploadProvider.notifier);
    final batch = Object();
    final first = notifier.uploadFile(
      localPath: 'content://first',
      fileName: 'photo.jpg',
      folderId: '42',
      batch: batch,
    );
    final second = notifier.uploadFile(
      localPath: 'content://second',
      fileName: 'photo.jpg',
      folderId: '42',
    );
    final active = container.read(uploadProvider).tasks;
    expect(active.map((task) => task.id).toSet().length, 2);
    expect(active.first.batch, same(batch));
    expect(
        active.every((task) => !task.isComplete && task.progress < 1), isTrue);
    notifier.dismissFailure(active.first.id);
    expect(container.read(uploadProvider).tasks.length, 2);
    repo.pending.first.completeError(Exception('UPLOAD_STATUS_UNKNOWN'));
    await first;
    expect(container.read(uploadProvider).tasks.first.hasError, isTrue);
    expect(container.read(uploadProvider).tasks.first.isComplete, isFalse);
    repo.pending.last.complete(_file);
    await second;
    expect(container.read(uploadProvider).tasks.last.isComplete, isTrue);
    expect(container.read(uploadProvider).tasks.last.progress, 1);
    expect(container.read(uploadProvider).hasVisibleTasks, isTrue);
    notifier.dismissFailure(active.first.id);
    expect(container.read(uploadProvider).hasVisibleTasks, isFalse);
  });

  test('repository rejects responses without a confirmed Telegram message ID',
      () async {
    const channel = MethodChannel('dev.aliabdollahzadeh.teledrive/telegram');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'uploadFile');
      return <String, dynamic>{'messageId': 0};
    });
    await expectLater(
      DriveRepositoryImpl().uploadFile(
        localPath: 'content://file',
        fileName: 'photo.jpg',
        folderId: '42',
      ),
      throwsA(isA<StateError>()
          .having((e) => e.message, 'message', 'UPLOAD_STATUS_UNKNOWN')),
    );
  });

  testWidgets(
      'unconfirmed Brazilian upload stays visible with a dismiss action',
      (tester) async {
    String? dismissed;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('pt', 'BR'),
      supportedLocales: AppText.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(
        body: UploadProgressCard(
          tasks: const [
            UploadTask(
                id: '1',
                fileName: 'foto.jpg',
                folderId: '42',
                hasError: true,
                error: 'UPLOAD_STATUS_UNKNOWN')
          ],
          onDismissFailure: (id) => dismissed = id,
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('foto.jpg'), findsOneWidget);
    expect(
        find.text(
            'O Telegram não confirmou o envio. Confira o destino antes de enviar novamente.'),
        findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    await tester.tap(find.byTooltip('Dispensar aviso de envio'));
    expect(dismissed, '1');
  });
}
