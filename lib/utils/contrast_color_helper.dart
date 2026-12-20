import 'dart:math';
import 'package:flutter/material.dart';
import '../config/app_text_colors.dart';

class ContrastColorHelper {
  ContrastColorHelper._();

  static Color randomCardColor(int seed) {
    final random = Random(seed);
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  static Color contrastingTextColor(Color background) {
    final brightness = ThemeData.estimateBrightnessForColor(background);
    return brightness == Brightness.dark
        ? AppTextColors.onDark
        : AppTextColors.onLight;
  }
}