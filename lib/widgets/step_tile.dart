import 'package:flutter/material.dart';

import '../data.dart';
import '../main.dart';

// One step of a guide: an emoji in a colored circle, with text beside it.
// Steps 1, 3, 5... have the circle on the left, the others on the right.
class StepTile extends StatelessWidget {
  final GuideStep step;
  final int index;

  const StepTile({super.key, required this.step, required this.index});

  @override
  Widget build(BuildContext context) {
    const List<Color> circleColors = [
      Color(0xFFFCEFCF), // pale yellow
      Color(0xFFD5EBE4), // pale green
      Color(0xFFF8DAD3), // pale pink
    ];

    final Widget circle = Container(
      width: 88,
      height: 88,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        // % goes back to the first color after the last one.
        color: circleColors[index % circleColors.length],
        shape: BoxShape.circle,
      ),
      child: Text(step.emoji, style: const TextStyle(fontSize: 40)),
    );

    final Widget words = Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            step.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            step.text,
            style: const TextStyle(fontSize: 14, height: 1.5, color: greyColor),
          ),
        ],
      ),
    );

    const Widget space = SizedBox(width: 16);

    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Row(
        children: index % 2 == 0
            ? [circle, space, words]
            : [words, space, circle],
      ),
    );
  }
}
