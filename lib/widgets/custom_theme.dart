import 'package:cardinal_quotes/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTheme {
  static final borderRadius = BorderRadius.circular(10.r);
  static final theme = ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: primaryColor,
      bottomSheetTheme: const BottomSheetThemeData(backgroundColor: primaryColor),
      colorScheme: const ColorScheme.light(secondary: secondaryColor),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        centerTitle: true,
        titleTextStyle: TextStyle(
            color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: IconThemeData(color: textColor),
        elevation: 0,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(
        const TextTheme(
          bodySmall: TextStyle(fontSize: 12, height: 1.83),
          bodyLarge: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w500, height: 1.375),
          bodyMedium: TextStyle(fontSize: 14, height: 1.5714),
          labelLarge:
          TextStyle(fontSize: 16, height: 2, fontWeight: FontWeight.w600),
          // titleLarge: const TextStyle(
          //     fontSize: 16, height: 2, fontWeight: FontWeight.w600),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 64),
          backgroundColor: secondaryColor,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          elevation: const WidgetStatePropertyAll<double>(0.0),
          splashFactory: NoSplash.splashFactory,
          shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.0))),
          shadowColor: const WidgetStatePropertyAll<Color>(secondaryColor),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 3,
        backgroundColor: primaryColor,
        showUnselectedLabels: true,
        selectedLabelStyle:
        GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w500),
        unselectedLabelStyle:
        GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w400),
        selectedItemColor: const Color(0xFF333333),
        unselectedItemColor: const Color(0xFF606060),
      ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        hintStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w400,
            fontSize: 15.0,
            color: Colors.grey.withOpacity(0.5)),
        labelStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w400,
            fontSize: 14.0,
            color: Colors.grey.withOpacity(0.5)),
        contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 18.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.0),
          borderSide:   BorderSide(
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.0),
          borderSide:   BorderSide(
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.0),
          borderSide:   BorderSide(
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
        fillColor: Colors.transparent,
        filled: true,
        focusColor: Colors.grey.withOpacity(0.5),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: primaryColor,
        selectionColor: primaryColor,
        selectionHandleColor: primaryColor,
      ),
      progressIndicatorTheme:
      const ProgressIndicatorThemeData(color: primaryColor));
}
