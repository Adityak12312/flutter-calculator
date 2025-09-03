import 'dart:math' as math;

class CalculatorUtils {
  static const int maxDigits = 10;
  static const double maxValue = 999999999999999;
  
  static bool isOperator(String value) {
    return ['+', '-', '×', '÷', '='].contains(value);
  }
  
  static bool isNumber(String value) {
    return double.tryParse(value) != null;
  }
  
  static String formatNumber(double number) {
    if (number == number.toInt()) {
      return number.toInt().toString();
    }
    
    String formatted = number.toStringAsFixed(8);
    formatted = formatted.replaceAll(RegExp(r'0*$'), '');
    formatted = formatted.replaceAll(RegExp(r'\.$'), '');
    
    if (formatted.length > maxDigits) {
      return number.toStringAsExponential(3);
    }
    
    return formatted;
  }
  
  static bool isValidNumber(String input) {
    if (input.isEmpty) return false;
    
    double? value = double.tryParse(input);
    if (value == null) return false;
    
    return value.abs() <= maxValue;
  }
  
  static double calculatePercentage(double value, double percentage) {
    return (value * percentage) / 100;
  }
  
  static String convertOperatorForDisplay(String operator) {
    switch (operator) {
      case '*':
        return '×';
      case '/':
        return '÷';
      default:
        return operator;
    }
  }
  
  static String convertOperatorForCalculation(String operator) {
    switch (operator) {
      case '×':
        return '*';
      case '÷':
        return '/';
      default:
        return operator;
    }
  }
}
