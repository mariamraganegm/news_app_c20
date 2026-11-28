import 'package:flutter/material.dart';
import 'package:news_app/core/theme/appColors.dart';

class AppTheme {
  AppColors appColors;
  AppTheme(this.appColors);
  ThemeData  get theme =>ThemeData(
    colorScheme: ColorScheme(brightness:appColors.brightness,
        primary:appColors.primaryColor,
        onPrimary: appColors.onPrimaryColor,
        secondary:appColors. secondaryColor,
        onSecondary: appColors.onSecondaryColor,
        error: appColors.errorColor,
        onError: appColors.onErrorColor,
        surface: appColors.surfaceColor,
        onSurface: appColors.onSurfaceColor),
    textTheme: TextTheme(
      titleLarge: TextStyle(color: appColors.primaryColor,fontWeight: FontWeight.w500,fontSize: 15),
      labelLarge:  TextStyle(color: appColors.onPrimaryColor,),
    )
  );
}