import 'package:flutter/material.dart';
import 'package:themoviedbapp/widgets/genre_selector.dart';
import 'package:themoviedbapp/widgets/header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 32, 32, 32),
      body: Column(
        children: [
          const Header(),
          GenreSlider(),
          Expanded(
            child: SafeArea(
              top: false,
              child: const Center(
                child: Text(
                  "Liste de films bientôt ici...",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
