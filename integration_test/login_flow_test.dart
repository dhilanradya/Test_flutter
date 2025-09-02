import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:validasiemail/login_page.dart'; 

void main() {
  testWidgets('Login form has email, password, and button',
      (WidgetTester tester) async {
    // Bungkus dengan MaterialApp
    await tester.pumpWidget(MaterialApp(home: LoginPage()));

    // cek widget ada
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    // input text
    await tester.enterText(find.byKey(const Key('emailField')), 'user@test.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '1234');

    // tekan tombol
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle(); // tunggu snackbar muncul

    // cek hasil
    expect(find.text('Login sukses'), findsOneWidget);
  });
}
