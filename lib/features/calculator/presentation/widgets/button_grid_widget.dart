// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_strings.dart';
// import '../../../../core/widgets/custom_button.dart';

// class ButtonGridWidget extends StatelessWidget {
//   final Function(String) onNumberPressed;
//   final Function(String) onOperatorPressed;
//   final VoidCallback onEqualsPressed;
//   final VoidCallback onClearPressed;
//   final VoidCallback onDecimalPressed;
//   final VoidCallback onPlusMinusPressed;
//   final VoidCallback onPercentPressed;
//   final VoidCallback onDeletePressed;
//   final String? selectedOperator;

//   const ButtonGridWidget({
//     super.key,
//     required this.onNumberPressed,
//     required this.onOperatorPressed,
//     required this.onEqualsPressed,
//     required this.onClearPressed,
//     required this.onDecimalPressed,
//     required this.onPlusMinusPressed,
//     required this.onPercentPressed,
//     required this.onDeletePressed,
//     this.selectedOperator,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           // First Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               CustomButton(
//                 text: AppStrings.clear,
//                 onPressed: onClearPressed,
//                 type: ButtonType.function,
//               ),
//               CustomButton(
//                 text: AppStrings.plusMinus,
//                 onPressed: onPlusMinusPressed,
//                 type: ButtonType.function,
//               ),
//               CustomButton(
//                 text: AppStrings.percent,
//                 onPressed: onPercentPressed,
//                 type: ButtonType.function,
//               ),
//               CustomButton(
//                 text: AppStrings.divide,
//                 onPressed: () => onOperatorPressed('÷'),
//                 type: ButtonType.operator,
//                 isSelected: selectedOperator == '÷',
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
          
//           // Second Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               CustomButton(
//                 text: AppStrings.seven,
//                 onPressed: () => onNumberPressed('7'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.eight,
//                 onPressed: () => onNumberPressed('8'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.nine,
//                 onPressed: () => onNumberPressed('9'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.multiply,
//                 onPressed: () => onOperatorPressed('×'),
//                 type: ButtonType.operator,
//                 isSelected: selectedOperator == '×',
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
          
//           // Third Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               CustomButton(
//                 text: AppStrings.four,
//                 onPressed: () => onNumberPressed('4'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.five,
//                 onPressed: () => onNumberPressed('5'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.six,
//                 onPressed: () => onNumberPressed('6'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.subtract,
//                 onPressed: () => onOperatorPressed('-'),
//                 type: ButtonType.operator,
//                 isSelected: selectedOperator == '-',
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
          
//           // Fourth Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               CustomButton(
//                 text: AppStrings.one,
//                 onPressed: () => onNumberPressed('1'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.two,
//                 onPressed: () => onNumberPressed('2'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.three,
//                 onPressed: () => onNumberPressed('3'),
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.add,
//                 onPressed: () => onOperatorPressed('+'),
//                 type: ButtonType.operator,
//                 isSelected: selectedOperator == '+',
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
          
//           // Fifth Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               CustomButton(
//                 text: AppStrings.zero,
//                 onPressed: () => onNumberPressed('0'),
//                 type: ButtonType.number,
//                 width: 168, // Double width for zero button
//               ),
//               CustomButton(
//                 text: AppStrings.decimal,
//                 onPressed: onDecimalPressed,
//                 type: ButtonType.number,
//               ),
//               CustomButton(
//                 text: AppStrings.equals,
//                 onPressed: onEqualsPressed,
//                 type: ButtonType.equals,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// Filename: lib/features/calculator/presentation/widgets/button_grid_widget.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_button.dart';

class ButtonGridWidget extends StatelessWidget {
  final Function(String) onNumberPressed;
  final Function(String) onOperatorPressed;
  final VoidCallback onEqualsPressed;
  final VoidCallback onClearPressed;
  final VoidCallback onDecimalPressed;
  final VoidCallback onPlusMinusPressed;
  final VoidCallback onPercentPressed;
  final VoidCallback onDeletePressed;
  final String? selectedOperator;

  const ButtonGridWidget({
    super.key,
    required this.onNumberPressed,
    required this.onOperatorPressed,
    required this.onEqualsPressed,
    required this.onClearPressed,
    required this.onDecimalPressed,
    required this.onPlusMinusPressed,
    required this.onPercentPressed,
    required this.onDeletePressed,
    this.selectedOperator,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final buttonHeight = (constraints.maxHeight - 40) / 5; // 5 rows
        final buttonWidth = (constraints.maxWidth - 48) / 4; // 4 buttons per row

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Column(
            children: [
              // First Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(AppStrings.clear, onClearPressed,
                      buttonWidth, buttonHeight, ButtonType.function),
                  _buildButton(AppStrings.plusMinus, onPlusMinusPressed,
                      buttonWidth, buttonHeight, ButtonType.function),
                  _buildButton(AppStrings.percent, onPercentPressed,
                      buttonWidth, buttonHeight, ButtonType.function),
                  _buildButton(AppStrings.divide,
                      () => onOperatorPressed('÷'), buttonWidth, buttonHeight,
                      ButtonType.operator,
                      isSelected: selectedOperator == '÷'),
                ],
              ),
              const SizedBox(height: 8),
              // Second Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(AppStrings.seven, () => onNumberPressed('7'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.eight, () => onNumberPressed('8'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.nine, () => onNumberPressed('9'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.multiply,
                      () => onOperatorPressed('×'), buttonWidth, buttonHeight,
                      ButtonType.operator,
                      isSelected: selectedOperator == '×'),
                ],
              ),
              const SizedBox(height: 8),
              // Third Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(AppStrings.four, () => onNumberPressed('4'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.five, () => onNumberPressed('5'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.six, () => onNumberPressed('6'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.subtract,
                      () => onOperatorPressed('-'), buttonWidth, buttonHeight,
                      ButtonType.operator,
                      isSelected: selectedOperator == '-'),
                ],
              ),
              const SizedBox(height: 8),
              // Fourth Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(AppStrings.one, () => onNumberPressed('1'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.two, () => onNumberPressed('2'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.three, () => onNumberPressed('3'),
                      buttonWidth, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.add, () => onOperatorPressed('+'),
                      buttonWidth, buttonHeight, ButtonType.operator,
                      isSelected: selectedOperator == '+'),
                ],
              ),
              const SizedBox(height: 8),
              // Fifth Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(AppStrings.zero, () => onNumberPressed('0'),
                      buttonWidth * 2 + 8, buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.decimal, onDecimalPressed, buttonWidth,
                      buttonHeight, ButtonType.number),
                  _buildButton(AppStrings.equals, onEqualsPressed, buttonWidth,
                      buttonHeight, ButtonType.equals),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildButton(String text, VoidCallback onPressed, double width,
      double height, ButtonType type,
      {bool isSelected = false}) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomButton(
        text: text,
        onPressed: onPressed,
        type: type,
        isSelected: isSelected,
      ),
    );
  }
}
