import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF4F7FC); // Soft cool white
  static const Color primary = Color(0xFF432C7A); // Deep purple
  static const Color secondary = Color(0xFF805BCA); // Vibrant purple
  static const Color accent = Color(0xFFFF6B6B); // Coral pink for deals/attention
  static const Color card = Colors.white;
  static const Color textMain = Color(0xFF1E1E2C);
  static const Color textSecondary = Color(0xFF7A7A90);
  
  static const Color gold = Color(0xFFFFD166);
  static const Color green = Color(0xFF06D6A0);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
