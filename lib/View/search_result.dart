import 'package:cinemax/View/movie_description.dart';
import 'package:cinemax/widget/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cinemax/theme/color.dart';
import 'package:cinemax/widget/custom_search_bar.dart';
import 'package:cinemax/controller/suggestion_controller.dart';
import 'package:cinemax/widget/movie_item.dart';


class SearchResult extends StatelessWidget {
  const SearchResult({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SuggestionController());

    return Scaffold(
      backgroundColor: AppColors.steelGray,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 50),
                CustomSearchBar(controller: controller),
                const SizedBox(height: 25),
                Expanded(child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final results = controller.filteredResults;
                  return ListView.builder(
                    itemCount: results.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final movie = results[index];
                      return movieItem(
                        movie,
                            () {
                          Get.to(() => const MovieDescription(), arguments: movie.id);
                        },
                      );// Pass onTap callback
                    },
                  );
                })),
              ],
            ),
          ),

          Obx(() {
            if (!controller.showSuggestions.value || controller.suggestions.isEmpty) return const SizedBox();
            return Positioned(
              top: MediaQuery.of(context).size.height * 0.1,
              left: MediaQuery.of(context).size.width * 0.06,
              right: MediaQuery.of(context).size.width * 0.2,
              child: Material(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.darkGrey,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.5,
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: controller.suggestions.length,
                    itemBuilder: (context, index) {
                      final movie = controller.suggestions[index];
                      return ListTile(
                        title:  CustomText(movie.movie,color: AppColors.white, fontSize: 14, textAlign: TextAlign.start),
                        onTap: () => controller.onSuggestionSelected(movie),
                      );
                    },
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
