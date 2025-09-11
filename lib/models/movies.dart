class Movie {
  final String image;
  final String title;
  final String description;

  Movie(this.image, this.title, this.description);

  static List<Movie> movieList() {
    return [
      Movie(
        "assets/images/noMovieFound.webp",
        "Inception",
        "Un film de science-fiction réalisé par Christopher Nolan.",
      ),
      Movie(
        "assets/images/noMovieFound.webp",
        "Interstellar",
        "Un voyage à travers l'espace et le temps",
      ),

      Movie(
        "assets/images/noMovieFound.webp",
        "The Dark Knight",
        "Batman affronte le Joker à Gotham",
      ),
      Movie(
        "assets/images/noMovieFound.webp",
        "The Dark Knight",
        "Batman affronte le Joker à Gotham",
      ),
    ];
  }
}
