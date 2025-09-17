import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movies_provider.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context);

    final favs = moviesProvider.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Mes Favoris")),
      body: favs.isEmpty
          ? const Center(child: Text("Aucun favori pour l’instant"))
          : ListView.builder(
        itemCount: favs.length,
        itemBuilder: (context, index) {
          final movie = favs[index];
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
