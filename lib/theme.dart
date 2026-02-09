import 'package:flutter/material.dart';

// Color Palette
class AppColors {
  static const background = Color(0xFF0B1220);
  static const cardBackground = Color(0xFF1E293B);
  static const darkCard = Color(0xFF1B2333);
  static const primary = Color(0xFF3B82F6);
  static const primaryLight = Color(0xFF60A5FA);
  static const accent = Color(0xFF8B5CF6);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFFB4B4B4);
  static const operator = Color(0xFF1E40AF);
  static const operatorGradientStart = Color(0xFF3B82F6);
  static const operatorGradientEnd = Color(0xFF1E40AF);
  static const equalButton = Color(0xFF2563EB);
}

final appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  fontFamily: 'Poppins',
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: AppColors.textPrimary),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
);
