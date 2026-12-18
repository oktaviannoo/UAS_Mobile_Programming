import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  static const String _apiKey = 'd52274433406910705ecfb0db76400ac';
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  static Future<List<Movie>> fetchMovies({
    String query = '',
    int genreId = 0,
  }) async {
    String url;

    if (query.isNotEmpty) {
      url = '$_baseUrl/search/movie?api_key=$_apiKey&query=$query';
    } else if (genreId != 0) {
      url = '$_baseUrl/discover/movie?api_key=$_apiKey&with_genres=$genreId';
    } else {
      url = '$_baseUrl/movie/popular?api_key=$_apiKey';
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List results = data['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data film (Kode: ${response.statusCode})');
    }
  }
}