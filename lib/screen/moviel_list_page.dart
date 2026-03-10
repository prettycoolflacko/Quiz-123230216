import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'detail.dart';

class MovieListPage extends StatefulWidget {
  final String nama;
  const MovieListPage({super.key, required this.nama});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  Set<int> addedMovies = {};
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text(
          'Welcome, ${widget.nama}!',
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {
          final movie = movieList[index];
          final bool added = addedMovies.contains(index);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailPage(movie: movie),
                ),
              );
            },
            child: Card(
              shape: const RoundedRectangleBorder(),
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: Image.network(
                  movie.imgUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text('${movie.title} (${movie.year})'),
                subtitle: Text('${movie.genre}\n⭐ ${movie.rating}/10'),
                isThreeLine: true,
                trailing: IconButton(
                  icon: Icon(
                    added ? Icons.bookmark : Icons.bookmark_border,
                    color: added ? Colors.blue : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      added ? addedMovies.remove(index) : addedMovies.add(index);
                    });
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}