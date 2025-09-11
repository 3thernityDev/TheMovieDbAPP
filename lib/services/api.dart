import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:themoviedbapp/models/movies.dart';

class Api {
  static final String? _apiKey = dotenv.env['API_TOKEN'];

  static const String _baseUrl = "https://api.themoviedb.org/3";

  static Future<List<Movie>> fetchMovies() async {
    final url = Uri.parse(
      '$_baseUrl/movie/popular?api_key=$_apiKey&language=fr-FR',
    );

    // print(dotenv.env['API_TOKEN']);

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];

      print("Film reçu: ${jsonEncode(results[0])}");

      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Erreur lors du chargement des films');
    }
  }
}
