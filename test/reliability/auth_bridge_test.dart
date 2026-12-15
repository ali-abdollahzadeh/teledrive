import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tele_drive/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:tele_drive/features/auth/domain/repositories/auth_repository.dart';
import 'package:tele_drive/services/storage/secure_storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
      'handles quick challenge, resend and 2FA transitions via native snapshot',
      () async {
    const method = MethodChannel('dev.aliabdollahzadeh.teledrive/telegram');
    const events =
        MethodChannel('dev.aliabdollahzadeh.teledrive/telegram_events');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    addTearDown(() {
      messenger.setMockMethodCallHandler(method, null);
      messenger.setMockMethodCallHandler(events, null);
    });
    FlutterSecureStorage.setMockInitialValues({});
    await SecureStorageService.instance.init();
    final repository = AuthRepositoryImpl(SecureStorageService.instance);

    final commands = <String>[];
    final requestedPhones = <String>[];
    var expireCode = false;
    Map<String, Object?> current = {
      'state': 'authorizationStateWaitPhoneNumber',
      'revision': 1,
    };
    void challenge(int revision, String delivery, {required bool canResend}) {
      current = {
        'state': 'authorizationStateWaitCode',
        'revision': revision,
        'deliveryType': delivery,
        'canResend': canResend,
        'retryAfterSeconds': 0,
      };
    }

    messenger.setMockMethodCallHandler(events, (_) async => null);
    messenger.setMockMethodCallHandler(method, (call) async {
      commands.add(call.method);
      switch (call.method) {
        case 'initialize':
          return null; // Existing TDLib client does not send another event.
        case 'getAuthState':
          return current;
        case 'sendPhoneNumber':
          requestedPhones.add((call.arguments as Map)['phone'] as String);
          challenge((current['revision'] as int) + 1,
              'AuthenticationCodeTypeTelegramMessage',
              canResend: true);
          return null;
        case 'resendCode':
          challenge((current['revision'] as int) + 1,
              'AuthenticationCodeTypeSms', canResend: false);
          return null;
        case 'checkCode':
          if (expireCode) {
            throw PlatformException(
                code: 'TDLIB_ERROR', message: 'PHONE_CODE_EXPIRED');
          }
          current = {'state': 'authorizationStateWaitPassword', 'revision': 4};
          return null;
        case 'checkPassword':
          current = {'state': 'authorizationStateReady', 'revision': 5};
          return null;
        default:
          throw StateError('Unexpected command: ${call.method}');
      }
    });
    const phone = '+15555550100';
    final first = await repository.sendCode(phone: phone);
    expect(first.type, 'AuthenticationCodeTypeTelegramMessage');
    expect(first.resendAt, isNotNull);
    final recoveredCode = await repository.recoverSession();
    expect(recoveredCode.step, AuthRecoveryStep.code);
    expect(recoveredCode.phone, phone);
    expect(recoveredCode.delivery?.type, first.type);
    final existing = await repository.sendCode(phone: phone);
    expect(existing.type, first.type);
    expect(commands.where((method) => method == 'sendPhoneNumber').length, 1);
    final resent = await repository.resendCode();
    expect(resent.type, 'AuthenticationCodeTypeSms');
    expect(resent.resendAt, isNull);
    await expectLater(repository.resendCode(), throwsStateError);
    expect(commands.where((method) => method == 'resendCode').length, 1);
    const otherPhone = '+15555550101';
    await repository.sendCode(phone: otherPhone);
    expect(requestedPhones, [phone, otherPhone]);
    expireCode = true;
    await expectLater(
        repository.verifyCode('12345'),
        throwsA(isA<Exception>().having(
            (error) => error.toString(), 'message', contains('PHONE_CODE_EXPIRED'))));
    await repository.sendCode(phone: otherPhone);
    expect(requestedPhones, [phone, otherPhone, otherPhone]);
    expireCode = false;
    expect(await repository.verifyCode('12345'), isFalse);
    expect((await repository.recoverSession()).step, AuthRecoveryStep.password);
    await expectLater(repository.sendCode(phone: otherPhone),
        throwsA(isA<AuthPasswordRequired>()));
    expect(requestedPhones, [phone, otherPhone, otherPhone]);
    expect(await repository.verifyPassword('test-only'), isTrue);
    expect(await repository.hasSession(), isTrue);
    expect((await repository.recoverSession()).step, AuthRecoveryStep.ready);
    current = {'state': 'authorizationStateWaitPhoneNumber', 'revision': 6};
    expect((await repository.recoverSession()).step, AuthRecoveryStep.signedOut);
    expect(await repository.hasSession(), isFalse);
  });
}
