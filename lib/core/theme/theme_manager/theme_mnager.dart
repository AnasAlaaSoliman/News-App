import 'package:flutter/material.dart';
import 'package:news_app/core/theme/color_pallette/color_pallete.dart';

class ThemeMnager {
  static ThemeData getLightTheme(){
    return ThemeData(scaffoldBackgroundColor: ColorPallete.light_ScaffoldColor,
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent,));
  }
}