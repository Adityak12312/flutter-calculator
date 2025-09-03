import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';

enum ButtonType {
  number,
  operator,
  function,
  equals,
}

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonType type;
  final bool isSelected;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.type,
    this.isSelected = false,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      width: width ?? 80,
      height: height ?? 80,
      margin: const EdgeInsets.all(4),
      child: Material(
        color: _getButtonColor(isDark),
        borderRadius: BorderRadius.circular(40),
        elevation: isSelected ? 4 : 2,
        child: InkWell(
          borderRadius: BorderRadius.circular(40),
          onTap: () {
            HapticFeedback.lightImpact();
            onPressed();
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: isSelected
                  ? Border.all(color: AppColors.primaryAccent, width: 2)
                  : null,
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: _getFontSize(),
                  fontWeight: FontWeight.w500,
                  color: _getTextColor(isDark),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getButtonColor(bool isDark) {
    if (isSelected && type == ButtonType.operator) {
      return Colors.white;
    }
    
    switch (type) {
      case ButtonType.number:
        return isDark ? AppColors.numberButtonDark : AppColors.numberButtonLight;
      case ButtonType.operator:
        return AppColors.operatorButton;
      case ButtonType.function:
        return isDark ? AppColors.functionButtonDark : AppColors.functionButtonLight;
      case ButtonType.equals:
        return AppColors.equalsButton;
    }
  }

  Color _getTextColor(bool isDark) {
    if (isSelected && type == ButtonType.operator) {
      return AppColors.operatorButton;
    }
    
    switch (type) {
      case ButtonType.number:
        return isDark ? AppColors.numberTextDark : AppColors.numberTextLight;
      case ButtonType.operator:
      case ButtonType.equals:
        return AppColors.operatorText;
      case ButtonType.function:
        return AppColors.functionText;
    }
  }

  double _getFontSize() {
    switch (type) {
      case ButtonType.number:
        return 28;
      case ButtonType.operator:
      case ButtonType.equals:
        return 32;
      case ButtonType.function:
        return 24;
    }
  }
}
