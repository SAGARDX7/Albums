import 'package:flutter/material.dart';
import '../models/photo_item.dart';
import '../widgets/photo_thumbnail_card.dart';
import 'photo_detail_screen.dart';

class AlbumPhotosScreen extends StatelessWidget {
  const AlbumPhotosScreen({
    super.key,
    required this.albumId,
    required this.photos,
  });

  final int albumId;
  final List<PhotoItem> photos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Album $albumId')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: photos.length,
        itemBuilder: (context, index) {
          final photo = photos[index];
          return PhotoThumbnailCard(
            photo: photo,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PhotoDetailScreen(photo: photo),
                ),
              );
            },
          );
        },
      ),
    );
  }
}