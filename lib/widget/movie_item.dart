import 'package:flutter/material.dart';
import 'package:cinemax/model/movie_result.dart';
import 'package:cinemax/theme/color.dart';
import 'package:cinemax/widget/custom_text.dart';

Widget movieItem(MovieResult movie, VoidCallback onTap) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16.0),
    child: InkWell(
      onTap: onTap,
      splashColor: AppColors.darkGrey,
      borderRadius: BorderRadius.circular(8.0),
      child:  Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              movie.poster,
              width: 112,
              height: 147,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Image.asset('assets/picture/no_image.png', width: 112, height: 147),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                freeBanner(),
                const SizedBox(height: 10),
                CustomText(
                  movie.movie,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 10),
                textInfo(
                    'assets/picture/icon/calendar.png', movie.year.toString()),
                const SizedBox(height: 10),
                textInfo('assets/picture/icon/clock.png',
                    '${convertToMinutes(movie.movieDuration)} Minutes'),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget freeBanner() => Container(
  width: 65,
  height: 20,
  decoration: const BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(8)),
    color: AppColors.lightBlue,
  ),
  child: const Center(
    child: CustomText('Free', fontSize: 10),
  ),
);

Widget textInfo(String iconPath, String text) => Row(
  children: [
    Image(image: AssetImage(iconPath)),
    const SizedBox(width: 5),
    CustomText(text, fontSize: 12, color: AppColors.textGrey),
  ],
);

int convertToMinutes(String duration) {
  final parts = duration.split(':');
  final hours = int.parse(parts[0]);
  final minutes = int.parse(parts[1]);
  return (hours * 60) + minutes;
}
