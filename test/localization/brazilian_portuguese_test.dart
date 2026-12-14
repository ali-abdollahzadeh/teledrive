import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tele_drive/core/constants/app_text.dart';
import 'package:tele_drive/features/auth/presentation/screens/login_credentials_screen.dart';
import 'package:tele_drive/features/drive/presentation/widgets/upload_options_sheet.dart';

Widget app(Widget screen) => ProviderScope(
      child: MaterialApp(
        supportedLocales: AppText.supportedLocales,
        localizationsDelegates: const [
          ...GlobalMaterialLocalizations.delegates,
          CountryLocalizations.delegate,
        ],
        home: screen,
      ),
    );

void setDeviceLocale(WidgetTester tester, Locale locale) {
  final dispatcher = tester.binding.platformDispatcher;
  dispatcher.localesTestValue = [locale];
  dispatcher.localeTestValue = locale;
  addTearDown(dispatcher.clearLocalesTestValue);
  addTearDown(dispatcher.clearLocaleTestValue);
}

void main() {
  testWidgets('Brazilian login is translated and defaults to +55',
      (tester) async {
    setDeviceLocale(tester, const Locale('pt', 'BR'));
    await tester.pumpWidget(app(const LoginCredentialsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Entrar com o Telegram'), findsOneWidget);
    expect(find.text('Número de telefone'), findsOneWidget);
    expect(find.text('+55'), findsOneWidget);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Informe o número de telefone vinculado ao Telegram.'),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'unsupported device language keeps English and prior country default',
      (tester) async {
    setDeviceLocale(tester, const Locale('de', 'DE'));
    await tester.pumpWidget(app(const LoginCredentialsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Sign In With Telegram'), findsOneWidget);
    expect(find.text('+39'), findsOneWidget);
  });

  testWidgets('translated upload sheet preserves its folder action',
      (tester) async {
    setDeviceLocale(tester, const Locale('pt', 'BR'));
    var folderSelected = false;
    await tester.pumpWidget(app(Scaffold(body: Builder(builder: (context) {
      return TextButton(
        onPressed: () => UploadOptionsSheet.show(
          context: context,
          onUploadFiles: () {},
          onUploadFolder: () => folderSelected = true,
        ),
        child: const Text('Open sheet'),
      );
    }))));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Enviar arquivos'), findsOneWidget);
    await tester.tap(find.text('Enviar pasta (.zip)'));
    await tester.pumpAndSettle();
    expect(folderSelected, isTrue);
  });

  testWidgets('auth errors and transfer counts are user-friendly in pt-BR',
      (tester) async {
    setDeviceLocale(tester, const Locale('pt', 'BR'));
    AppStrings? resolved;
    await tester.pumpWidget(app(Builder(builder: (context) {
      resolved = AppText.of(context);
      return const SizedBox.shrink();
    })));
    await tester.pumpAndSettle();
    expect(resolved, isNotNull);
    final strings = resolved!;
    expect(strings.authError(AppText.phoneCodeInvalidMessage),
        'O código de verificação está incorreto.');
    expect(strings.authError(AppText.registrationRequiredMessage),
        startsWith('Use uma conta ativa do Telegram'));
    expect(strings.codeSentTo, 'Digite o código de verificação para');
    expect(strings.verificationDeliveryHint,
        'Siga as instruções do Telegram para encontrar o código.');
    expect(strings.didntReceiveCode, 'Não recebeu o código?');
    expect(strings.uploadFirstFile,
        'Envie um arquivo para Mensagens Salvas ou para uma pasta.');
    expect(strings.uploadingCount(1), 'Enviando 1 arquivo…');
    expect(strings.uploadingCount(2), 'Enviando 2 arquivos…');
  });
}
