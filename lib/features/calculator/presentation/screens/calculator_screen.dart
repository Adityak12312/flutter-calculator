import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/calculator_provider.dart';
import '../widgets/display_widget.dart';
import '../widgets/button_grid_widget.dart';

class CalculatorScreen extends ConsumerWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calculatorState = ref.watch(calculatorProvider);
    final calculatorNotifier = ref.read(calculatorProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                // Display Section: allow flexible height
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: constraints.maxHeight * 0.3,
                  ),
                  child: DisplayWidget(
                    display: calculatorState.display,
                    expression: calculatorState.expression,
                    hasError: calculatorState.hasError,
                  ),
                ),

                // Buttons Section: takes remaining space
                Expanded(
                  child: ButtonGridWidget(
                    onNumberPressed: calculatorNotifier.inputNumber,
                    onOperatorPressed: calculatorNotifier.inputOperator,
                    onEqualsPressed: calculatorNotifier.calculate,
                    onClearPressed: calculatorNotifier.clear,
                    onDecimalPressed: calculatorNotifier.inputDecimal,
                    onPlusMinusPressed: calculatorNotifier.toggleSign,
                    onPercentPressed: calculatorNotifier.percent,
                    onDeletePressed: calculatorNotifier.delete,
                    selectedOperator: calculatorState.operator,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
