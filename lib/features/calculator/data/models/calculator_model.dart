class CalculatorModel {
  final String display;
  final String expression;
  final double? firstOperand;
  final double? secondOperand;
  final String? operator;
  final bool waitingForOperand;
  final bool hasError;
  final String? errorMessage;

  const CalculatorModel({
    this.display = '0',
    this.expression = '',
    this.firstOperand,
    this.secondOperand,
    this.operator,
    this.waitingForOperand = false,
    this.hasError = false,
    this.errorMessage,
  });

  CalculatorModel copyWith({
    String? display,
    String? expression,
    double? firstOperand,
    double? secondOperand,
    String? operator,
    bool? waitingForOperand,
    bool? hasError,
    String? errorMessage,
  }) {
    return CalculatorModel(
      display: display ?? this.display,
      expression: expression ?? this.expression,
      firstOperand: firstOperand ?? this.firstOperand,
      secondOperand: secondOperand ?? this.secondOperand,
      operator: operator ?? this.operator,
      waitingForOperand: waitingForOperand ?? this.waitingForOperand,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  CalculatorModel clearOperands() {
    return copyWith(
      firstOperand: null,
      secondOperand: null,
      operator: null,
    );
  }

  @override
  String toString() {
    return 'CalculatorModel(display: $display, expression: $expression, firstOperand: $firstOperand, secondOperand: $secondOperand, operator: $operator, waitingForOperand: $waitingForOperand, hasError: $hasError, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CalculatorModel &&
        other.display == display &&
        other.expression == expression &&
        other.firstOperand == firstOperand &&
        other.secondOperand == secondOperand &&
        other.operator == operator &&
        other.waitingForOperand == waitingForOperand &&
        other.hasError == hasError &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode {
    return display.hashCode ^
        expression.hashCode ^
        firstOperand.hashCode ^
        secondOperand.hashCode ^
        operator.hashCode ^
        waitingForOperand.hashCode ^
        hasError.hashCode ^
        errorMessage.hashCode;
  }
}
