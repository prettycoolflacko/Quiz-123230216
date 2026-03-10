import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieModel movie;

  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text(movie.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                movie.imgUrl,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 100),
              ),
            ),
            const SizedBox(height: 16),
            Text(movie.title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Year: ${movie.year}'),
            Text('Genre: ${movie.genre}'),
            Text('Director: ${movie.director}'),
            Text('Rating: ${movie.rating}'),
            const SizedBox(height: 8),
            Text('Casts: ${movie.casts.join(', ')}'),
            const SizedBox(height: 8),
            const Text('Synopsis:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(movie.synopsis),
          ],
        ),
      ),
    );
  }
}
