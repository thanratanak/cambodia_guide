import 'package:flutter/material.dart';

import '../data.dart';
import '../main.dart';
import '../widgets/menu_card.dart';
import '../widgets/step_tile.dart';
import 'guide_screen.dart';
import 'phrases_screen.dart';

// The first screen of the app.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Opens another screen on top of this one.
  void openScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text(
          'CAMBODIA GUIDE',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            letterSpacing: 3,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome text
          const Text(
            'សូមស្វាគមន៍',
            style: TextStyle(fontSize: 16, color: greyColor),
          ),
          const Text(
            'Welcome to Cambodia.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: darkColor,
            ),
          ),
          const Text(
            'What do you need?',
            style: TextStyle(fontSize: 15, color: greyColor),
          ),
          const SizedBox(height: 16),
          // 6 cards in a grid with 3 columns.
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.85, // cards are a little taller than wide
            // The grid is inside a ListView, so the ListView does the scrolling.
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              MenuCard(
                icon: 'assets/icons/airport.png',
                title: 'Just landed',
                onTap: () {
                  openScreen(context, const GuideScreen(guide: airportGuide));
                },
              ),
              MenuCard(
                icon: 'assets/icons/transport.png',
                title: 'Getting around',
                onTap: () {
                  openScreen(context, const GuideScreen(guide: transportGuide));
                },
              ),
              MenuCard(
                icon: 'assets/icons/phrases.png',
                title: 'Khmer phrases',
                onTap: () {
                  openScreen(context, const PhrasesScreen());
                },
              ),
              // These 3 have no onTap yet, so they show a SOON badge.
              const MenuCard(icon: 'assets/icons/food.png', title: 'Food'),
              const MenuCard(
                icon: 'assets/icons/phnompenh.png',
                title: 'Phnom Penh',
              ),
              const MenuCard(
                icon: 'assets/icons/motorbike.png',
                title: 'Motorbike route',
              ),
            ],
          ),
          const SizedBox(height: 32),

          // The airport steps are also shown on the home screen.
          Text(
            airportGuide.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: darkColor,
            ),
          ),
          Text(
            airportGuide.subtitle,
            style: const TextStyle(fontSize: 14, color: greyColor),
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < airportGuide.steps.length; i++)
            StepTile(step: airportGuide.steps[i], index: i),

          // Footer
          const Divider(),
          const SizedBox(height: 8),
          const Text(
            'Prices can change. Check them before you travel.\n'
            'Class project. Design inspired by Daertam.',
            style: TextStyle(fontSize: 12, height: 1.6, color: greyColor),
          ),
        ],
      ),
    );
  }
}
