import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Constants/app_colors.dart';

/// Typography used across the login screen.
class AppTextStyles {
  static final headline = GoogleFonts.montserrat(
    color: AppColors.white,
    fontSize: 24,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static final badge = GoogleFonts.montserrat(
    color: AppColors.black,
    fontSize: 14,
    fontWeight: FontWeight.w800,
  );

  static final body = GoogleFonts.montserrat(
    color: AppColors.greyText,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static final button = GoogleFonts.montserrat(
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );
}
