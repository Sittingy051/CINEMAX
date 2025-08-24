import 'package:get/get.dart';
import '../model/movie_result.dart';
import '../service/movie_service.dart';

class MovieDetailController extends GetxController {
  final movieDetail = Rxn<MovieResult>();
  final isLoading = false.obs;

  void loadMovieDetailById(int id) async {
    isLoading.value = true;
    try {
      final movie = Get.find<MovieService>().allMovies.firstWhere((m) => m.id == id);
      movieDetail.value = movie;
    } catch (e) {
      movieDetail.value = null;
      Get.snackbar('Error', 'Movie not found');
    } finally {
      isLoading.value = false;
    }
  }
}

