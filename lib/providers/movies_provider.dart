import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/tmdb_api.dart';

class MoviesProvider extends ChangeNotifier {
  final _api = TMDbApi("e1b2c32f0a1646c227ebc383dbe37f8d");

  List<Movie> _movies = [];
  final Set<int> _favorites = {};
  List<Movie> get movies => _movies;
  List<Movie> get favorites =>
      _movies.where((m) => _favorites.contains(m.id)).toList();
  int get favoritesCount => _favorites.length;

  Future<void> loadMovies() async {
    _movies = await _api.fetchNowPlaying();
    notifyListeners();
  }

  void toggleFavorite(int id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }

  bool isFavorite(int id) => _favorites.contains(id);
}
