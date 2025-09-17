import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class TMDbApi {
  final String apiKey;
  static const _base = 'https://api.themoviedb.org/3';

  TMDbApi(this.apiKey);

  Future<List<Movie>> fetchNowPlaying({String language = 'fr-FR'}) async {
    final url = Uri.parse("$_base/movie/now_playing?api_key=$apiKey&language=$language&page=1");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Erreur API: ${response.statusCode}");
    }

    final data = json.decode(response.body) as Map<String, dynamic>;
    final List results = data['results'] as List;
    return results.map((e) => Movie.fromJson(e)).toList();
  }
}
