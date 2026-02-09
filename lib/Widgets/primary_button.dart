import 'package:flutter/material.dart';

import '../Utils/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final Color background;
  final Color textColor;
  final VoidCallback onPressed;
  final double opacity;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.background,
    required this.textColor,
    required this.onPressed,
    this.opacity = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: textColor,
          elevation: 6,
          shadowColor: Colors.black54,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 22),
          shape: const StadiumBorder(),
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(color: textColor),
        ),
      ),
    );
  }
}
