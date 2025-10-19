import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Themes {
  ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Color(0xFF93b7be),
    appBarTheme: AppBarTheme(backgroundColor: Color(0xFF4300FF)),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: Colors.white),
      prefixIconColor: Colors.white,
      suffixIconColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.sp),
        borderSide: BorderSide(width: 2.w, color: Color(0xFF08CB00)),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.sp),
        borderSide: BorderSide(width: 2.w, color: Colors.deepOrange),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 3.w, color: Color(0xFFDD0303)),
        borderRadius: BorderRadius.circular(15.sp),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 2.w, color: Color(0xFFDD0303)),
        borderRadius: BorderRadius.circular(15.sp),
      ),
      errorStyle: TextStyle(color: Color(0xFFE62727), fontSize: 15.sp),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 2.w, color: Color(0xFFF5F5F0)),
        borderRadius: BorderRadius.circular(15.sp),
      ),
      labelStyle: TextStyle(color: Colors.white),
    ),
    textTheme: TextTheme(
      labelLarge: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 25.sp,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF4300FF),
        textStyle: TextStyle(
          fontSize: 18.sp,
          color: Color(0xFF4300FF),
          fontWeight: FontWeight.bold,
        ),
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30.sp),
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: Colors.white),
    ),
  );

  ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Color(0xFF1d1a31),
    appBarTheme: AppBarTheme(backgroundColor: Colors.deepPurple),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
