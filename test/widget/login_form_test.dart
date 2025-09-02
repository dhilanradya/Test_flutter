import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:validasiemail/login_page.dart';

void main() {
  testWidgets('Login form has email, password, and button', (WidgetTester tester) async {
    // Bungkus dengan MaterialApp supaya ada ScaffoldMessenger
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    // cek widget ada
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    // isi form
    await tester.enterText(find.byKey(const Key('emailField')), 'user@test.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '1234');

    // klik tombol login
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pump(); // jalankan animation frame snackbar

    // verifikasi hasil
    expect(find.text("Login sukses"), findsOneWidget);
  });
}
