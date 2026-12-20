import 'package:flutter/material.dart';
import '../config/app_text_sizes.dart';
import '../utils/contrast_color_helper.dart';

class AlbumCard extends StatelessWidget {
  const AlbumCard({
    super.key,
    required this.albumId,
    required this.onTap,
  });

  final int albumId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bgColor = ContrastColorHelper.randomCardColor(albumId * 7919);
    final textColor = ContrastColorHelper.contrastingTextColor(bgColor);

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            '$albumId',
            style: TextStyle(
              fontSize: AppTextSizes.albumNumber,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}