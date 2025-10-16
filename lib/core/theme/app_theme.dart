import 'package:flutter/material.dart';
import 'button_styles.dart';
import 'text_styles.dart';

const Color _seedColor = Color(0xFFEEB011);

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorSchemeSeed: _seedColor,
  textTheme: customTextTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    backgroundColor: _seedColor,
    foregroundColor: Colors.white,
    titleTextStyle: customTextTheme.titleLarge?.copyWith(color: Colors.white),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: _seedColor, width: 2),
    ),
  ),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorSchemeSeed: _seedColor,
  textTheme: customTextTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  appBarTheme: const AppBarTheme(
    centerTitle: true,
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: _seedColor, width: 2),
    ),
  ),
);
