import 'package:cinemax/theme/color.dart';
import 'package:cinemax/controller/suggestion_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSearchBar extends StatelessWidget {
  final SuggestionController controller;

  const CustomSearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.height * 0.34,
          height: 40,
          child: TextField(
            controller: controller.controller,
            onChanged: controller.onTextChanged,
            onSubmitted: (_) => controller.onSubmit(),
            style: GoogleFonts.montserrat(color: AppColors.white),
            cursorColor: AppColors.white,
            decoration: InputDecoration(
              hintText: 'Search...',
              hintStyle: GoogleFonts.montserrat(color: AppColors.hintWhite),
              filled: true,
              fillColor: AppColors.darkGrey,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(width: MediaQuery.of(context).size.width * 0.04),
        GestureDetector(
          onTap: controller.clear,
          child:  Text('Cancel', style: GoogleFonts.montserrat(color: AppColors.white,)),
        ),
      ],
    );
  }
}
