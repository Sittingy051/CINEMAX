import 'package:cinemax/model/movie_result.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:cinemax/config/constants.dart';

class MovieService {
  RxList<MovieResult> allMovies = <MovieResult>[].obs;

  Future<void> fetchAllMovies() async {
    try {
      final response = await http.get(Uri.parse(AppConstants.getUrl));

      if (response.statusCode == 200) {
        final data = movieResultFromJson(response.body);
        allMovies.assignAll(data);
      } else {
        throw Exception('Failed to load movies');
      }
    } catch (e) {
      throw Exception('Error fetching movies: $e');
    }
  }

  MovieResult? getMovieDetails(String movieName) {
    return allMovies.firstWhereOrNull((movie) => movie.movie == movieName);
  }
}
