class Movie {
  final String image;
  final String title;
  final String description;

  Movie({required this.image, required this.title, required this.description});

// Liste API
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      image: "https://image.tmdb.org/t/p/w500${json['poster_path']}",
      title: json['title'] ?? 'Titre inconnu',
      description: json['overview'] ?? 'Aucune description disponible',
    );
  }

  // Liste de test
  static List<Movie> movieList() {
    return [
      Movie(
        image: "assets/images/noMovieFound.webp",
        title: "Inception",
        description:
            "Un film de science-fiction réalisé par Christopher Nolan.",
      ),
      Movie(
        image: "assets/images/noMovieFound.webp",
        title: "Interstellar",
        description: "Un voyage à travers l'espace et le temps",
      ),
      Movie(
        image: "assets/images/noMovieFound.webp",
        title: "The Dark Knight",
        description: "Batman affronte le Joker à Gotham",
      ),
    ];
  }
}
