import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'screens/albums_grid_screen.dart';
import 'services/photo_api_service.dart';

void main() {
  runApp(const AlbumsApp());
}

class AlbumsApp extends StatelessWidget {
  const AlbumsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Albums',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: AlbumsGridScreen(apiService: PhotoApiService()),
    );
  }
}