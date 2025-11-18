import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF00897B);
  static const primaryDark = Color(0xFF00695C);
  static const accent = Color(0xFF26C6DA);
  static const background = Color(0xFFE0F2F1);
  static const cardBg = Colors.white;
  static const success = Color(0xFF66BB6A);
  static const warning = Color(0xFFFF9800);
  static const error = Color(0xFFEF5350);
  static const gradientStart = Color(0xFF00897B);
  static const gradientEnd = Color(0xFF26C6DA);
}

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primary,
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.background,
    ),
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'Poppins',
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}