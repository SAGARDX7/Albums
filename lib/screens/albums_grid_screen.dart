import 'package:flutter/material.dart';
import '../models/photo_item.dart';
import '../services/photo_api_service.dart';
import '../widgets/album_card.dart';
import 'albums_photos_screen.dart';

class AlbumsGridScreen extends StatefulWidget {
  const AlbumsGridScreen({super.key, required this.apiService});

  final PhotoApiService apiService;

  @override
  State<AlbumsGridScreen> createState() => _AlbumsGridScreenState();
}

class _AlbumsGridScreenState extends State<AlbumsGridScreen> {
  late final Future<Map<int, List<PhotoItem>>> _albumsFuture;

  @override
  void initState() {
    super.initState();
    _albumsFuture = _loadGroupedAlbums();
  }

  Future<Map<int, List<PhotoItem>>> _loadGroupedAlbums() async {
    final photos = await widget.apiService.fetchPhotos();
    final grouped = <int, List<PhotoItem>>{};

    for (final photo in photos) {
      grouped.putIfAbsent(photo.albumId, () => []).add(photo);
    }

    final sortedKeys = grouped.keys.toList()..sort();
    return {for (final key in sortedKeys) key: grouped[key]!};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Albums')),
      body: FutureBuilder<Map<int, List<PhotoItem>>>(
      future: _albumsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Could not load albums: ${snapshot.error}'),
            ),
          );
        }

        final albums = snapshot.data ?? {};
        final albumIds = albums.keys.toList();

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.15,
          ),
          itemCount: albumIds.length,
          itemBuilder: (context, index) {
            final albumId = albumIds[index];
            final photos = albums[albumId]!;
            return AlbumCard(
              albumId: albumId,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AlbumPhotosScreen(
                      albumId: albumId,
                      photos: photos,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
      ),
    );
  }
}