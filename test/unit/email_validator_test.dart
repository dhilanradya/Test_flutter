import 'package:flutter_test/flutter_test.dart';
import 'package:validasiemail/validators.dart';

void main() {
  group('Email Validator', () {
    test('Valid email returns true', () {
      expect(Validators.isValidEmail('test@example.com'), true);
    });

    test('Invalid email returns false', () {
      expect(Validators.isValidEmail('invalidemail'), false);
      expect(Validators.isValidEmail('test@'), false);
      expect(Validators.isValidEmail('test@example'), false);
    });
  });
}
