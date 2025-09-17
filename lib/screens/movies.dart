import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movies_provider.dart';
import '../screens/favorites.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});
  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<MoviesProvider>(context, listen: false).loadMovies());
  }

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Films à l'affiche"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FavoritesPage(),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Center(
              child: Text("Favoris: ${moviesProvider.favoritesCount}"),
            ),
          ),
        ],
      ),
      body: moviesProvider.movies.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: moviesProvider.movies.length,
        itemBuilder: (context, index) {
          final movie = moviesProvider.movies[index];
          final posterUrl = movie.posterPath != null
              ? "https://image.tmdb.org/t/p/w200${movie.posterPath}"
              : null;

          return ListTile(
            leading: posterUrl != null
                ? Image.network(posterUrl, width: 50)
                : const Icon(Icons.movie),
            title: Text(movie.title),
            trailing: Checkbox(
              value: moviesProvider.isFavorite(movie.id),
              onChanged: (_) =>
                  moviesProvider.toggleFavorite(movie.id),
            ),
          );
        },
      ),
    );
  }
}
