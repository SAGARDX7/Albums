import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_urls.dart';
import '../models/photo_item.dart';

class PhotoApiService {
  PhotoApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<PhotoItem>> fetchPhotos() async {
    final uri = Uri.parse(AppUrls.photosEndpoint);
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load photos (HTTP ${response.statusCode})');
    }

    final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => PhotoItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}