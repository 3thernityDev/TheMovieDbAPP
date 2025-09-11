import 'package:flutter/material.dart';

class GenreSlider extends StatelessWidget {
  const GenreSlider({super.key});

  final List<String> genres = const [
    "Action",
    "Comédie",
    "Science-fiction",
    "Drame",
    "Horreur",
    "Romance",
    "Animation",
    "Documentaire",
    "Thriller",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: genres.length,
          itemBuilder: (context, index) {
            final genre = genres[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
              child: Container(
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    genre,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: "FuturaHandwritten",
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
