class Calculator {
  /// Функція виду y = (x - 3) / (4 + x)
  double calculate(double x) {
    if (x == -4) throw Exception("Division by zero");
    return (x - 3) / (4 + x);
  }
}
