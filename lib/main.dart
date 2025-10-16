import 'package:flutter/material.dart';
import 'package:palindromo_app/core/theme/app_theme.dart';
import 'package:palindromo_app/features/palindromo/presentation/pages/palindromo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Verificador de Palíndromos',
      debugShowCheckedModeBanner: false,
      theme: lightTheme, // Use the new lightTheme
      darkTheme: darkTheme, // Use the new darkTheme
      themeMode: ThemeMode.system, // Automatically adapt to system settings
      home: const PalindromoPage(),
    );
  }
}