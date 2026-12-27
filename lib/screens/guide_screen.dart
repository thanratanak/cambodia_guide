import 'package:flutter/material.dart';

import '../data.dart';
import '../main.dart';
import '../widgets/step_tile.dart';

// Shows any guide. The Home screen decides which one to send here.
class GuideScreen extends StatelessWidget {
  final Guide guide;

  const GuideScreen({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(), // adds the back button for us
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            guide.label,
            style: const TextStyle(fontSize: 14, color: greyColor),
          ),
          Text(
            guide.title,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              color: darkColor,
            ),
          ),
          Text(
            guide.subtitle,
            style: const TextStyle(fontSize: 15, color: greyColor),
          ),
          const SizedBox(height: 28),
          for (int i = 0; i < guide.steps.length; i++)
            StepTile(step: guide.steps[i], index: i),
        ],
      ),
    );
  }
}
