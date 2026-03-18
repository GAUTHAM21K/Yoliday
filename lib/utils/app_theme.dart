import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryOrange = Color(0xFFDF5532);
  static const Color activeOrange = Color(0xFFDF5532);

  // Neutral Colors
  static const Color textMain = Color(0xFF303030);
  static const Color textSecondary = Color(0xFFD6D1D5);
  static const Color textFaint = Color(0xFF9E95A2);
  static const Color greyBorder = Color(0xFFE0E0E0);
  static const Color white = Colors.white;

  // Gradients
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFF39519), Color(0xFFFFCD67)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static List<BoxShadow> navShadow = [
    BoxShadow(
      color: const Color(0x1A303030),
      blurRadius: 6,
      offset: const Offset(0, -3),
    ),
  ];
}
