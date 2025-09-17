import 'package:flutter/material.dart';
import '../models/movie.dart';

class FavoritesPage extends StatelessWidget {
  final List<Movie> favorites;
  const FavoritesPage({Key? key, required this.favorites}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mes Favoris")),
      body: favorites.isEmpty
          ? const Center(child: Text("Aucun favori pour l’instant"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final movie = favorites[index];
          final posterUrl = movie.posterPath != null
              ? "https://image.tmdb.org/t/p/w200${movie.posterPath}"
              : null;

          return ListTile(
            leading: posterUrl != null
                ? Image.network(posterUrl, width: 50)
                : const Icon(Icons.movie),
            title: Text(movie.title),
          );
        },
      ),
    );
  }
}
