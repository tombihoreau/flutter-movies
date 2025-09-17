import 'package:flutter/material.dart';
import 'models/movie.dart';
import 'services/tmdb_api.dart';
import 'screens/favorites.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MoviesPage(),
    );
  }
}

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  final _api = TMDbApi("e1b2c32f0a1646c227ebc383dbe37f8d");
  late Future<List<Movie>> _future;
  final Set<int> _favorites = {};
  List<Movie> _allMovies = [];

  @override
  void initState() {
    super.initState();
    _future = _api.fetchNowPlaying();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Films à l'affiche"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              final favMovies = _allMovies.where((m) => _favorites.contains(m.id)).toList();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesPage(favorites: favMovies),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Center(child: Text("Favoris: ${_favorites.length}")),
          ),
        ],
      ),
      body: FutureBuilder<List<Movie>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Erreur: ${snapshot.error}"));
          }
          final movies = snapshot.data ?? [];
          _allMovies = movies;

          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final m = movies[index];
              final posterUrl = m.posterPath != null
                  ? "https://image.tmdb.org/t/p/w200${m.posterPath}"
                  : null;
              final isFavorite = _favorites.contains(m.id);

              return ListTile(
                leading: posterUrl != null
                    ? Image.network(posterUrl, width: 50)
                    : const Icon(Icons.movie),
                title: Text(m.title),
                trailing: Checkbox(
                  value: isFavorite,
                  onChanged: (checked) {
                    setState(() {
                      if (checked == true) {
                        _favorites.add(m.id);
                      } else {
                        _favorites.remove(m.id);
                      }
                    });
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
