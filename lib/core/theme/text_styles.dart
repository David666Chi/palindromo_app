import 'package:flutter/material.dart';

final TextTheme customTextTheme = const TextTheme(
  // Style for the result display. Color will be handled by the theme.
  displayMedium: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),

  // Style for the app bar title.
  titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),

  // Default body text style.
  bodyLarge: TextStyle(fontSize: 18),

  // Style for labels or secondary text, like the initial message.
  bodyMedium: TextStyle(fontSize: 16),
);
