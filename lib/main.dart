import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const CambodiaGuideApp());
}

// The colors used in the whole app.
const Color backgroundColor = Color(0xFFF2F1ED);
const Color darkColor = Color(0xFF1C1917);
const Color greyColor = Color(0xFF6B655F);
const Color orangeColor = Color(0xFFF2A007);

class CambodiaGuideApp extends StatelessWidget {
  const CambodiaGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cambodia Guide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: orangeColor),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: darkColor,
          // Keep the same color when the page scrolls under the bar.
          scrolledUnderElevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
