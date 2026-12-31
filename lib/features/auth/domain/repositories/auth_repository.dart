abstract class AuthRepository {
  /// Returns true if a Telegram session already exists on this device.
  Future<bool> hasSession();

  /// Initialize TDLib and send the verification code to the user's Telegram app.
  ///
  /// Telegram api_id and api_hash are stored on the Android native side.
  /// Flutter only sends the user's phone number.
  Future<AuthCodeDelivery> sendCode({
    required String phone,
  });

  Future<AuthCodeDelivery> resendCode();

  /// Verify the code.
  /// Returns true if authenticated, false if 2FA is required.
  Future<bool> verifyCode(String code);

  /// Verify the 2FA password.
  /// Returns true if authenticated.
  Future<bool> verifyPassword(String password);

  /// Log out and clear session.
  Future<void> logout();

  /// Restore an existing TDLib session.
  /// Returns true if TDLib reaches authorizationStateReady.
  Future<AuthRecovery> recoverSession();
}

/// The current account already passed code verification; do not restart it.
class AuthPasswordRequired implements Exception {
  const AuthPasswordRequired();
}

enum AuthRecoveryStep { signedOut, code, password, ready }

class AuthRecovery {
  final AuthRecoveryStep step;
  final String phone;
  final AuthCodeDelivery? delivery;

  const AuthRecovery(this.step, {this.phone = '', this.delivery});
}

/// The allowed delivery route and resend timing for the current challenge.
class AuthCodeDelivery {
  final String type;
  final DateTime? resendAt;

  const AuthCodeDelivery({required this.type, this.resendAt});

  factory AuthCodeDelivery.fromNative(Map<String, dynamic> value) {
    final timeout = (value['retryAfterSeconds'] as num?)?.toInt() ?? 0;
    return AuthCodeDelivery(
      type: value['deliveryType'] as String? ?? '',
      resendAt: value['canResend'] == true
          ? DateTime.now().add(Duration(seconds: timeout < 0 ? 0 : timeout))
          : null,
    );
  }
}
