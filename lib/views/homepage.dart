import 'package:flutter/material.dart';
import 'package:themoviedbapp/models/movies.dart';
import 'package:themoviedbapp/services/api.dart';
import 'package:themoviedbapp/widgets/genre_selector.dart';
import 'package:themoviedbapp/widgets/header.dart';
import 'package:themoviedbapp/widgets/movie_list.dart';
import 'package:themoviedbapp/widgets/movie_slider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 32, 32, 32),
      body: Column(
        children: [
          const Header(),
          SizedBox(height: 60, child: GenreSlider()),

          Expanded(
            child: FutureBuilder<List<Movie>>(
              future: Api.fetchMovies(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erreur : ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final movies = snapshot.data!;
                  return Column(
                    children: [
                      SizedBox(
                        child: SafeArea(
                          child: MovieCarousel(movies: Movie.movieList()),
                        ),
                      ),
                      Expanded(child: MovieList(movies: movies)),
                    ],
                  );
                } else {
                  return const Center(child: Text('Aucun film trouvé'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
