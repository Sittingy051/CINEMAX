import 'package:flutter/material.dart';
import 'package:cinemax/theme/color.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final TextOverflow overflow;
  final int maxLines;
  final TextDecoration decoration;
  final FontStyle fontStyle;
  final bool softWrap;

  const CustomText(
      this.text, {
        super.key,
        this.color = AppColors.white,
        this.fontSize = 18.0,
        this.fontWeight = FontWeight.normal,
        this.textAlign = TextAlign.center,
        this.overflow = TextOverflow.clip,
        this.maxLines = 1,
        this.decoration = TextDecoration.none,
        this.fontStyle = FontStyle.normal,
        this.softWrap = true,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        decoration: decoration,
        fontStyle: fontStyle,
      ),
      textAlign: textAlign,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      softWrap: softWrap,
    );
  }
}
