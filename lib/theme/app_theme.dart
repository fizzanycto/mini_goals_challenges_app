// lib/theme/app_theme.dart

import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF7C6FE0);
  static const primaryLight = Color(0xFFEDE9FB);
  static const primaryDark = Color(0xFF5A4FC7);

  static const orange = Color(0xFFF59542);
  static const orangeLight = Color(0xFFFEF0E4);

  static const green = Color(0xFF3DB870);
  static const greenLight = Color(0xFFE4F5EC);

  static const textDark = Color(0xFF2D2250);
  static const textMuted = Color(0xFF9B8FC7);
  static const textLight = Color(0xFFB0A8CC);

  static const cardBg = Colors.white;
  static const pageBg = Color(0xFFF8F7FF);
  static const borderColor = Color(0xFFE8E4F5);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.pageBg,
        ),
        scaffoldBackgroundColor: AppColors.pageBg,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          labelStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
          hintStyle: const TextStyle(color: AppColors.textLight, fontSize: 13),
        ),
      );
}