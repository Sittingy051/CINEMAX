import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:cinemax/controller/movie_detail_controller.dart';
import 'package:cinemax/theme/color.dart';
import 'package:cinemax/widget/custom_text.dart';
import 'package:cinemax/widget/video_widget.dart';

class MovieDescription extends StatelessWidget {
  const MovieDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final int movieId = Get.arguments;
    final controller = Get.put(MovieDetailController())
      ..loadMovieDetailById(movieId);

    return Scaffold(
      backgroundColor: AppColors.steelGray,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final movie = controller.movieDetail.value;
        if (movie == null) {
          return const Center(
              child: Text("Movie details not found",
                  style: TextStyle(color: AppColors.white)));
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _appBar(movie.movie),
                const SizedBox(height: 16),
                _videoPlayer(movie.video.the480P, context),
                const SizedBox(height: 32),
                _posterAndInfo(movie),
                const SizedBox(height: 24),
                Text(
                  'Director: ${movie.director}',
                  style: GoogleFonts.montserrat(
                      fontSize: 16, color: AppColors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'Description: ${movie.fullLine}',
                  style: GoogleFonts.montserrat(
                      fontSize: 16, color: AppColors.white),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _appBar(String title) =>
      Container(
        padding: const EdgeInsets.only(top: 40, bottom: 12),
        child: Row(
          children: [
            GestureDetector(
                onTap: () => Get.back(),
                child:
                    const Icon(Icons.arrow_back_ios_new, color: Colors.white)),
            const SizedBox(width: 20),
            Expanded(
              child: CustomText(
                title,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
                textAlign: TextAlign.left,
              ),
            ),
          ],
        ),
      );

  Widget _videoPlayer(String url, BuildContext context) => Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: 200,
          color: AppColors.grey,
          child: ClipRect(child: VideoPlayerWidget(url: url)),
        ),
      );

  Widget _posterAndInfo(movie) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(movie.poster, width: 125, height: 175),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.movie,
                  style: GoogleFonts.montserrat(
                      fontSize: 22 ,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white),
                ),
                const SizedBox(height: 8),
                _iconText('assets/picture/icon/calendar.png',
                    DateFormat('d MMMM y').format(movie.releaseDate)),
                const SizedBox(height: 4),
                _iconText('assets/picture/icon/clock.png',
                    '${_convertToMinutes(movie.movieDuration)} Minutes'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.green, size: 20,),
                    CustomText(
                      " ${movie.totalWhoasInMovie} TotalWhoa",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );

  Widget _iconText(String iconPath, String text) => Row(
        children: [
          Image.asset(iconPath),
          const SizedBox(width: 5),
          CustomText(text, fontSize: 16, color: AppColors.white),
        ],
      );

  int _convertToMinutes(String duration) {
    final parts = duration.split(':');
    final hours = int.parse(parts[0]);
    final minutes = int.parse(parts[1]);
    return hours * 60 + minutes;
  }
}
