// Filename: test/calculator_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/features/calculator/domain/calculator_service.dart';
import 'package:calculator_app/features/calculator/data/models/calculator_model.dart';

void main() {
  group('Calculator Service Tests', () {
    late CalculatorService calculatorService;

    setUp(() {
      calculatorService = CalculatorService();
    });

    test('should perform basic addition correctly', () {
      var state = const CalculatorModel();
      state = calculatorService.handleNumberInput(state, '2');
      state = calculatorService.handleOperatorInput(state, '+');
      state = calculatorService.handleNumberInput(state, '3');
      state = calculatorService.handleEquals(state);
      expect(state.display, equals('5'));
    });

    test('should perform basic subtraction correctly', () {
      var state = const CalculatorModel();
      state = calculatorService.handleNumberInput(state, '5');
      state = calculatorService.handleOperatorInput(state, '-');
      state = calculatorService.handleNumberInput(state, '3');
      state = calculatorService.handleEquals(state);
      expect(state.display, equals('2'));
    });

    test('should perform basic multiplication correctly', () {
      var state = const CalculatorModel();
      state = calculatorService.handleNumberInput(state, '4');
      state = calculatorService.handleOperatorInput(state, '×');
      state = calculatorService.handleNumberInput(state, '3');
      state = calculatorService.handleEquals(state);
      expect(state.display, equals('12'));
    });

    test('should perform basic division correctly', () {
      var state = const CalculatorModel();
      state = calculatorService.handleNumberInput(state, '12');
      state = calculatorService.handleOperatorInput(state, '÷');
      state = calculatorService.handleNumberInput(state, '4');
      state = calculatorService.handleEquals(state);
      expect(state.display, equals('3'));
    });

    test('should throw exception when dividing by zero', () {
      var state = const CalculatorModel();
      state = calculatorService.handleNumberInput(state, '10');
      state = calculatorService.handleOperatorInput(state, '÷');
      state = calculatorService.handleNumberInput(state, '0');
      state = calculatorService.handleEquals(state);
      expect(state.hasError, isTrue);
      expect(state.errorMessage, contains('division'));
    });

    test('should handle number input correctly', () {
      const initialState = CalculatorModel();
      final result = calculatorService.handleNumberInput(initialState, '5');
      expect(result.expression, equals('5'));
      expect(result.display, equals('5'));
      expect(result.hasError, isFalse);
    });

    test('should handle decimal input correctly', () {
      const initialState = CalculatorModel(expression: '5', display: '5');
      final result = calculatorService.handleDecimalInput(initialState);
      expect(result.expression, equals('5.'));
      expect(result.display, equals('5.'));
    });

    test('should not add multiple decimal points', () {
      const initialState = CalculatorModel(expression: '5.5', display: '5.5');
      final result = calculatorService.handleDecimalInput(initialState);
      expect(result.expression, equals('5.5'));
      expect(result.display, equals('5.5'));
    });

    test('should handle clear operation', () {
      const initialState = CalculatorModel(
        expression: '123',
        display: '123',
      );
      final result = calculatorService.handleClear(initialState);
      expect(result.expression, equals(''));
      expect(result.display, equals('0'));
    });

    test('should handle plus/minus toggle positive to negative and back', () {
      var state = const CalculatorModel(expression: '5', display: '5');
      state = calculatorService.handlePlusMinus(state);
      expect(state.expression, equals('-5'));
      expect(state.display, equals('-5'));

      state = calculatorService.handlePlusMinus(state);
      expect(state.expression, equals('5'));
      expect(state.display, equals('5'));
    });

    test('should not toggle plus/minus if display is zero or error', () {
      const zeroState = CalculatorModel(expression: '0', display: '0');
      final zeroResult = calculatorService.handlePlusMinus(zeroState);
      expect(zeroResult.expression, equals('0'));
      expect(zeroResult.display, equals('0'));

      const errorState = CalculatorModel(expression: 'Error', display: 'Error', hasError: true);
      final errorResult = calculatorService.handlePlusMinus(errorState);
      expect(errorResult.expression, equals('Error'));
      expect(errorResult.display, equals('Error'));
    });

    test('should handle percentage input (appended as %)', () {
      var state = const CalculatorModel(expression: '50', display: '50');
      state = calculatorService.handlePercentInput(state);
      expect(state.expression, equals('50%'));
      expect(state.display, equals('50%'));
    });

    test('should handle percentage on negative numbers (appended as %)', () {
      var state = const CalculatorModel(expression: '-20', display: '-20');
      state = calculatorService.handlePercentInput(state);
      expect(state.expression, equals('-20%'));
      expect(state.display, equals('-20%'));
    });

    test('should ignore percentage input if error state', () {
      const errorState = CalculatorModel(expression: 'Error', display: 'Error', hasError: true);
      final result = calculatorService.handlePercentInput(errorState);
      expect(result.expression, equals('Error'));
      expect(result.display, equals('Error'));
    });

    test('should handle delete properly', () {
      var state = const CalculatorModel(expression: '123', display: '123');
      state = calculatorService.handleDelete(state);
      expect(state.expression, equals('12'));
      expect(state.display, equals('12'));

      state = const CalculatorModel(expression: '7', display: '7');
      state = calculatorService.handleDelete(state);
      expect(state.expression, equals('0'));
      expect(state.display, equals('0'));
    });

    test('should clear error on first input after error', () {
      var state = const CalculatorModel(expression: 'Error', display: 'Error', hasError: true);
      state = calculatorService.handleNumberInput(state, '7');
      expect(state.expression, equals('7'));
      expect(state.display, equals('7'));
      expect(state.hasError, isFalse);
    });

    test('should perform chained operations correctly (operator precedence)', () {
      var state = const CalculatorModel();
      state = calculatorService.handleNumberInput(state, '2');
      state = calculatorService.handleOperatorInput(state, '+');
      state = calculatorService.handleNumberInput(state, '3');
      state = calculatorService.handleOperatorInput(state, '×');
      state = calculatorService.handleNumberInput(state, '4');
      state = calculatorService.handleEquals(state);

      expect(state.display, equals('14')); // correct math precedence result
    });
  });
}
