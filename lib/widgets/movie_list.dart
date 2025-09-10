import 'package:flutter/material.dart';

class MovieList extends StatelessWidget {
  const MovieList({super.key});

  final List<Map<String, String>> movies = const [
    {
      "title": "Inception",
      "description":
          "Un film de science-fiction réalisé par Christopher Nolan.",
      "image": "assets/images/noMovieFound.webp",
    },
    {
      "title": "Interstellar",
      "description": "Un voyage à travers l’espace et le temps.",
      "image": "assets/images/noMovieFound.webp",
    },
    {
      "title": "The Dark Knight",
      "description": "Batman affronte le Joker à Gotham.",
      "image": "assets/images/noMovieFound.webp",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: movies.length,
      separatorBuilder: (context, index) =>
          const Divider(color: Colors.white24),
      itemBuilder: (context, index) {
        final movie = movies[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                children: [
                  Image.asset(
                    movie["image"]!,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.play_arrow, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie["title"]!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movie["description"]!,
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
