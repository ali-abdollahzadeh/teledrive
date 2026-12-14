import 'dart:async';

import '../../domain/repositories/auth_repository.dart';
import '../../../../services/platform/native_telegram_channel.dart';
import '../../../../services/storage/secure_storage_service.dart';
import '../../../../core/constants/app_constants.dart';

/// Real Telegram authentication via TDLib. Credentials remain on the device.
class AuthRepositoryImpl implements AuthRepository {
  final SecureStorageService _storage;
  AuthRepositoryImpl(this._storage);

  static const _phone = 'authorizationStateWaitPhoneNumber';
  static const _code = 'authorizationStateWaitCode';
  static const _password = 'authorizationStateWaitPassword';
  static const _ready = 'authorizationStateReady';
  static const _loginStates = {
    _phone,
    _code,
    _password,
    _ready,
    'authorizationStateWaitRegistration'
  };

  @override
  Future<bool> hasSession() async {
    final isLoggedIn = await _storage.read(StorageKeys.isLoggedIn);
    final phone = await _storage.read(StorageKeys.phone);
    return isLoggedIn == 'true' && phone != null && phone.isNotEmpty;
  }

  @override
  Future<AuthCodeDelivery> sendCode({required String phone}) async {
    final number = phone.trim();
    if (number.isEmpty) throw ArgumentError('Phone number is required.');
    final previousPhone = await _storage.read(StorageKeys.phone);
    final initial = await _runAndWait(
      _loginStates,
      NativeTelegramChannel.initialize,
      timeout: 30,
    );
    if (initial['state'] == _ready) {
      throw StateError('Telegram already has an active session.');
    }
    if (initial['state'] == _password &&
        (previousPhone == number ||
            previousPhone == null ||
            previousPhone.isEmpty)) {
      throw const AuthPasswordRequired();
    }
    if (initial['state'] == _code && previousPhone == number) {
      return AuthCodeDelivery.fromNative(initial);
    }
    final challenge = await _runAndWait(
      {_code},
      () => NativeTelegramChannel.sendPhoneNumber(number),
      afterRevision: (initial['revision'] as num?)?.toInt(),
    );
    await _storage.write(StorageKeys.phone, number);
    return AuthCodeDelivery.fromNative(challenge);
  }

  @override
  Future<AuthCodeDelivery> resendCode() async {
    final previous = await NativeTelegramChannel.getAuthState();
    if (previous?['state'] != _code || previous?['canResend'] != true) {
      throw StateError('RESEND_UNAVAILABLE');
    }
    final challenge = await _runAndWait(
      {_code},
      NativeTelegramChannel.resendCode,
      afterRevision: (previous?['revision'] as num?)?.toInt(),
    );
    return AuthCodeDelivery.fromNative(challenge);
  }

  @override
  Future<bool> verifyCode(String code) async {
    if (code.trim().isEmpty) throw ArgumentError('Login code is required.');
    final Map<String, dynamic> state;
    try {
      state = await _runAndWait(
        {_ready, _password},
        () => NativeTelegramChannel.checkCode(code.trim()),
      );
    } catch (error) {
      if (error.toString().contains('PHONE_CODE_EXPIRED')) {
        // Do not mistake the expired challenge for a fresh one if the user
        // returns to the number screen and requests another code.
        await _storage.delete(StorageKeys.phone);
      }
      rethrow;
    }
    if (state['state'] != _ready) return false;
    await _storage.write(StorageKeys.isLoggedIn, 'true');
    return true;
  }

  @override
  Future<bool> verifyPassword(String password) async {
    if (password.isEmpty) throw ArgumentError('Password is required.');
    await _runAndWait(
      {_ready},
      () => NativeTelegramChannel.checkPassword(password),
    );
    await _storage.write(StorageKeys.isLoggedIn, 'true');
    return true;
  }

  @override
  Future<void> logout() async {
    await NativeTelegramChannel.logout();
    await _storage.deleteAll();
  }

  @override
  Future<AuthRecovery> recoverSession() async {
    try {
      final state = await _runAndWait(
        _loginStates,
        NativeTelegramChannel.initialize,
        timeout: 20,
      );
      final phone = await _storage.read(StorageKeys.phone) ?? '';
      final step = switch (state['state']) {
        _ready => AuthRecoveryStep.ready,
        _code when phone.isNotEmpty => AuthRecoveryStep.code,
        _password => AuthRecoveryStep.password,
        _ => AuthRecoveryStep.signedOut,
      };
      await _storage.write(StorageKeys.isLoggedIn,
          step == AuthRecoveryStep.ready ? 'true' : 'false');
      return AuthRecovery(step,
          phone: phone,
          delivery: step == AuthRecoveryStep.code
              ? AuthCodeDelivery.fromNative(state)
              : null);
    } catch (_) {
      // A transport failure is not proof the local session was revoked.
      return const AuthRecovery(AuthRecoveryStep.signedOut);
    }
  }

  /// Arm the stream before the command and read the native snapshot after it.
  /// A snapshot closes the race with Flutter registering the event channel;
  /// revisions prevent an old code challenge satisfying a resend.
  Future<Map<String, dynamic>> _runAndWait(
    Set<String> states,
    Future<void> Function() command, {
    int timeout = 25,
    int? afterRevision,
  }) async {
    final settled = Completer<Map<String, dynamic>>();
    void fail(Object error, [StackTrace? stackTrace]) {
      if (!settled.isCompleted) settled.completeError(error, stackTrace);
    }

    void accept(Map<String, dynamic>? event) {
      if (event == null || settled.isCompleted) return;
      final state = event['state'];
      if (event['type'] == 'error') {
        fail(Exception(event['message'] ?? 'Unknown Telegram error'));
      } else if (states.contains(state) &&
          (afterRevision == null ||
              ((event['revision'] as num?)?.toInt() ?? -1) > afterRevision)) {
        settled.complete(event);
      }
    }

    final subscription = NativeTelegramChannel.authStateStream.listen(
      accept,
      onError: (Object error, StackTrace stack) => fail(error, stack),
    );
    final timer = Timer(
      Duration(seconds: timeout),
      () => fail(TimeoutException('Telegram auth timed out')),
    );
    try {
      // Listen to both futures immediately to capture a rapid terminal state/error.
      final results = await Future.wait<Object?>([
        settled.future,
        Future<void>.sync(command).then<Object?>((_) async {
          if (!settled.isCompleted) {
            accept(await NativeTelegramChannel.getAuthState());
          }
          return null;
        }),
      ], eagerError: true);
      return results.first as Map<String, dynamic>;
    } finally {
      timer.cancel();
      await subscription.cancel();
    }
  }
}
