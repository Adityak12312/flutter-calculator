import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class DisplayWidget extends StatelessWidget {
  final String display;
  final String expression;
  final bool hasError;

  const DisplayWidget({
    super.key,
    required this.display,
    required this.expression,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), // small vertical padding
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkDisplayBackground
            : AppColors.lightDisplayBackground,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (expression.isNotEmpty)
            Text(
              expression,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: hasError
                        ? AppColors.errorColor
                        : AppColors.lightDisplayText.withOpacity(0.7),
                  ),
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              display,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color:
                        hasError ? AppColors.errorColor : AppColors.lightDisplayText,
                    fontSize: _getDisplayFontSize(display),
                  ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  double _getDisplayFontSize(String text) {
    if (text.length <= 8) return 56;
    if (text.length <= 12) return 44;
    if (text.length <= 16) return 36;
    return 28;
  }
}
