import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_function_app/calculator.dart';

void main() {
  group('Calculator', () {
    final calc = Calculator();

    test('calculate correct value', () {
      expect(calc.calculate(1), (1 - 3) / (4 + 1)); // -2/5
      expect(calc.calculate(0), -3/4);
    });

    test('throws exception on division by zero', () {
      expect(() => calc.calculate(-4), throwsException);
    });
  });
}
