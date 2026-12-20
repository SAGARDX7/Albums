import 'package:flutter/material.dart';
import 'app_text_colors.dart';
import 'app_text_sizes.dart';

class AppTheme {
  AppTheme._();

  static const Color scaffoldBackground = Color(0xFFF6F7FB);
  static const Color cardBorderWhite = Colors.white;
  static const Color seedColor = Color(0xFF2563EB);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: AppTextSizes.appBarTitle,
          fontWeight: FontWeight.w600,
          color: AppTextColors.primary,
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: AppTextSizes.photoId,
          fontWeight: FontWeight.bold,
          color: AppTextColors.primary,
        ),
        bodyLarge: TextStyle(
          fontSize: AppTextSizes.photoTitle,
          fontWeight: FontWeight.w500,
          color: AppTextColors.secondary,
        ),
        bodyMedium: TextStyle(
          fontSize: AppTextSizes.bodyMessage,
          color: AppTextColors.secondary,
        ),
      ),
    );
  }
}