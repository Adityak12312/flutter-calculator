import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/calculator_model.dart';
import '../../domain/calculator_service.dart';

final calculatorServiceProvider = Provider<CalculatorService>((ref) {
  return CalculatorService();
});

final calculatorProvider = StateNotifierProvider<CalculatorNotifier, CalculatorModel>((ref) {
  final service = ref.watch(calculatorServiceProvider);
  return CalculatorNotifier(service);
});

class CalculatorNotifier extends StateNotifier<CalculatorModel> {
  final CalculatorService _service;

  CalculatorNotifier(this._service) : super(const CalculatorModel());

  void inputNumber(String number) {
    state = _service.handleNumberInput(state, number);
  }

  void inputDecimal() {
    state = _service.handleDecimalInput(state);
  }

  void inputOperator(String operator) {
    state = _service.handleOperatorInput(state, operator);
  }

  void calculate() {
    state = _service.handleEquals(state);
  }

  void clear() {
    state = _service.handleClear(state);
  }

  void toggleSign() {
    state = _service.handlePlusMinus(state);
  }

  void percent() {
    state = _service.handlePercentInput(state);
  }

  void delete() {
    state = _service.handleDelete(state);
  }
}
