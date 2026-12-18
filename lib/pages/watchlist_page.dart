import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'movie_detail_page.dart';

class WatchlistService {
  static final List<Movie> items = [];

  static void add(Movie movie) {
    if (!items.any((m) => m.id == movie.id)) {
      items.add(movie);
    }
  }

  static void remove(int movieId) {
    items.removeWhere((m) => m.id == movieId);
  }
}

class WatchlistPage extends StatefulWidget {
  const WatchlistPage({super.key});

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> {
  @override
  Widget build(BuildContext context) {
    final movies = WatchlistService.items;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E2C),
        title: const Text('Watchlist Saya'),
      ),
      body: movies.isEmpty
          ? const Center(
        child: Text(
          'Belum ada film di watchlist.',
          style: TextStyle(color: Colors.white70),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Card(
            color: const Color(0xFF1E1E2C),
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Image.network(
                movie.posterPath,
                width: 48,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                const Icon(Icons.movie, color: Colors.white54),
              ),
              title: Text(
                movie.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Rating: ${movie.voteAverage.toStringAsFixed(1)} • ${movie.releaseDate}',
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Color(0xFFE50914)),
                onPressed: () {
                  setState(() {
                    WatchlistService.remove(movie.id);
                  });
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MovieDetailPage(movie: movie),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
