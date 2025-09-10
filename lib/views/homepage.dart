import 'package:flutter/material.dart';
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
          SizedBox(
            child: SafeArea(
              child: MovieCarousel(
                movies: [
                  "assets/images/noMovieFound.webp",
                  "assets/images/noMovieFound.webp",
                  "assets/images/noMovieFound.webp",
                ],
              ),
            ),
          ),
          Expanded(child: MovieList()),
        ],
      ),
    );
  }
}
