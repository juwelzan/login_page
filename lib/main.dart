// ignore_for_file: use_key_in_widget_constructors, sized_box_for_whitespace, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:text_field_validation/dashboard_screen/d_screen.dart';
import 'package:text_field_validation/email_name_date_sereen/email_name.dart';
import 'package:text_field_validation/password_screen/password_screen.dart';
import 'package:text_field_validation/test.dart';
import 'package:text_field_validation/themes.dart';

void main() {
  runApp(ScreenUtilInit(designSize: Size(360, 690), child: MyApp()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      theme: Themes().lightTheme,
      darkTheme: Themes().darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: "emailForm",
      routes: {
        "passwordC": (context) => PasswordScreen(),
        "emailForm": (context) => EmailNameScreen(),
        "dashboard": (context) => DScreen(),
        "test": (context) => MyApps(),
      },
    );
  }
}
