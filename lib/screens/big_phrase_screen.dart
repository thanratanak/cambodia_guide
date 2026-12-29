import 'package:flutter/material.dart';

import '../data.dart';
import '../main.dart';

// Shows one phrase very big, so a driver or seller can read it.
class BigPhraseScreen extends StatelessWidget {
  final Phrase phrase;

  const BigPhraseScreen({super.key, required this.phrase});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: orangeColor,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // FittedBox makes long phrases smaller so they fit.
                    FittedBox(
                      child: Text(
                        phrase.khmer,
                        style: const TextStyle(
                          fontSize: 80,
                          height: 1.8,
                          fontWeight: FontWeight.bold,
                          color: darkColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      phrase.english,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: darkColor,
                      ),
                    ),
                    Text(
                      '"${phrase.sound}"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, color: darkColor),
                    ),
                  ],
                ),
              ),
            ),
            // Close button in the top right corner.
            Positioned(
              top: 12,
              right: 12,
              child: IconButton.filled(
                tooltip: 'Close',
                iconSize: 28,
                style: IconButton.styleFrom(
                  backgroundColor: darkColor,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
