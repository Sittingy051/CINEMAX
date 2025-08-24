import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/movie_result.dart';
import '../service/movie_service.dart';

class SuggestionController extends GetxController {
  final controller = TextEditingController();
  final movieService = Get.put(MovieService());

  final suggestions = <MovieResult>[].obs;
  final basicMovies = <MovieResult>[].obs;
  final filteredResults = <MovieResult>[].obs;

  final isLoading = false.obs;
  final debouncedQuery = ''.obs;
  final showSuggestions = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMovies();

    debounce(debouncedQuery, (_) => filterResults(), time: const Duration(milliseconds: 300));
  }

  Future<void> fetchMovies() async {
    isLoading.value = true;
    try {
      await movieService.fetchAllMovies();
      basicMovies.value = movieService.allMovies;
      filteredResults.value = basicMovies;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void onTextChanged(String value) {
    debouncedQuery.value = value;
    showSuggestions.value = value.isNotEmpty;
  }

  void filterResults() {
    final query = debouncedQuery.value.toLowerCase();
    if (query.isEmpty) {
      filteredResults.value = basicMovies;
      suggestions.clear();
    } else {
      final matches = basicMovies
          .where((m) => m.movie.toLowerCase().contains(query))
          .toList();

      final seenTitles = <String>{};
      final uniqueSuggestions = matches.where((movie) {
        final isNew = !seenTitles.contains(movie.movie);
        seenTitles.add(movie.movie);
        return isNew;
      }).toList();

      suggestions.value = uniqueSuggestions;
      filteredResults.value = matches;
    }
  }

  void onSuggestionSelected(MovieResult movie) {
    controller.text = movie.movie;
    debouncedQuery.value = movie.movie;
    showSuggestions.value = false;
  }

  void clear() {
    controller.clear();
    debouncedQuery.value = '';
    filteredResults.value = basicMovies;
    suggestions.clear();
    showSuggestions.value = false;
  }

  void onSubmit() {
    debouncedQuery.value = controller.text.trim();
    showSuggestions.value = false;
  }
}
