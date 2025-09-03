// Filename: lib/features/calculator/domain/calculator_service.dart

import 'package:calculator_app/core/constants/app_strings.dart';
import 'package:calculator_app/core/utils/calculator_utils.dart';
import '../data/models/calculator_model.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorService {
  // Preprocess '%' in expression:
  // 1) Insert implicit multiplication: "88%2" → "88%*2"
  // 2) Convert "number%" to "(number*0.01)"
  String preprocessPercentage(String input) {
    // Step 1: implicit multiplication after % if followed by a digit
    input = input.replaceAllMapped(
      RegExp(r'%(\d)'),
      (m) => '%*${m.group(1)}',
    );

    // Step 2: actual % conversion
    final regExp = RegExp(r'(\d+(\.\d+)?)%');
    return input.replaceAllMapped(regExp, (match) {
      final number = match.group(1);
      return '($number*0.01)';
    });
  }

  // Evaluate full expression using math_expressions with operator precedence
  String evaluateExpression(String rawExpression) {
    try {
      final expression = preprocessPercentage(
          rawExpression.replaceAll('×', '*').replaceAll('÷', '/'));

      Parser p = Parser();
      Expression exp = p.parse(expression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      if (!eval.isFinite) return "Error";
      return CalculatorUtils.formatNumber(eval);
    } catch (_) {
      return "Error";
    }
  }

  // Button handlers build up state.expression and state.display

  CalculatorModel handleNumberInput(CalculatorModel state, String number) {
    if (state.hasError) {
      return const CalculatorModel()
          .copyWith(expression: number, display: number, hasError: false);
    }
    if (state.waitingForOperand) {
      return state.copyWith(
          expression: number, display: number, waitingForOperand: false);
    }
    final newExpr = state.expression + number;
    return state.copyWith(expression: newExpr, display: newExpr);
  }

  CalculatorModel handleDecimalInput(CalculatorModel state) {
    if (state.hasError) {
      return const CalculatorModel()
          .copyWith(expression: '0.', display: '0.', hasError: false);
    }
    if (state.waitingForOperand) {
      return state.copyWith(
          expression: '0.', display: '0.', waitingForOperand: false);
    }
    final segments = state.expression.split(RegExp(r'[+\-×÷*/]'));
    if (segments.isNotEmpty && segments.last.contains('.')) return state;
    final newExpr = state.expression + '.';
    return state.copyWith(expression: newExpr, display: newExpr);
  }

  CalculatorModel handleOperatorInput(CalculatorModel state, String op) {
    if (state.hasError) return state;
    if (state.expression.isEmpty) {
      if (op == '-') {
        return state.copyWith(expression: '-', display: '-');
      }
      return state;
    }
    if (RegExp(r'[+\-×÷*/]$').hasMatch(state.expression)) {
      final newExpr =
          state.expression.substring(0, state.expression.length - 1) + op;
      return state.copyWith(expression: newExpr, display: newExpr);
    }
    final newExpr = state.expression + op;
    return state.copyWith(expression: newExpr, display: newExpr);
  }

  CalculatorModel handlePercentInput(CalculatorModel state) {
    if (state.hasError || state.expression.isEmpty) return state;
    if (state.expression.endsWith('%')) return state;
    final newExpr = state.expression + '%';
    return state.copyWith(expression: newExpr, display: newExpr);
  }

  CalculatorModel handleEquals(CalculatorModel state) {
    if (state.hasError || state.expression.isEmpty) return state;

    final result = evaluateExpression(state.expression);
    if (result == "Error") {
      if (state.expression.contains(RegExp(r'÷0([^\d\.]|$)')) ||
          state.expression.contains(RegExp(r'/0([^\d\.]|$)'))) {
        return state.copyWith(
            hasError: true, errorMessage: 'division by zero');
      }
      return state.copyWith(
          hasError: true, errorMessage: AppStrings.errorInvalidOperation);
    }
    return state.copyWith(
      display: result,
      expression: result,
      waitingForOperand: true,
      hasError: false,
      errorMessage: null,
    );
  }

  CalculatorModel handleClear(CalculatorModel state) =>
      const CalculatorModel();

  CalculatorModel handlePlusMinus(CalculatorModel state) {
    if (state.hasError || state.expression.isEmpty) return state;
    final expr = state.expression;

    // Simple number case
    if (RegExp(r'^-?\d+\.?\d*%?$').hasMatch(expr)) {
      if (expr.startsWith('-')) {
        return state.copyWith(
            expression: expr.substring(1), display: expr.substring(1));
      } else if (expr != '0') {
        final toggled = '-$expr';
        return state.copyWith(expression: toggled, display: toggled);
      }
      return state;
    }

    // Complex expression case
    final regex = RegExp(r'([+\-×÷*/])(-?\d+\.?\d*%?)$');
    final m = regex.firstMatch(expr);
    if (m != null) {
      final op = m.group(1)!;
      var numPart = m.group(2)!;
      String toggled;
      if (numPart.startsWith('-')) {
        toggled = numPart.substring(1);
      } else if (numPart != '0') {
        toggled = '-$numPart';
      } else {
        return state;
      }
      final prefix = expr.substring(0, m.start);
      final newExpr = prefix + op + toggled;
      return state.copyWith(expression: newExpr, display: newExpr);
    }
    return state;
  }

  CalculatorModel handleDelete(CalculatorModel state) {
    if (state.hasError) return const CalculatorModel();
    if (state.expression.isEmpty) return state;
    final newExpr = state.expression.substring(0, state.expression.length - 1);
    return state.copyWith(
      expression: newExpr.isEmpty ? '0' : newExpr,
      display: newExpr.isEmpty ? '0' : newExpr,
    );
  }
}
