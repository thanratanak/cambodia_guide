import 'package:flutter/material.dart';

import '../data.dart';
import '../main.dart';
import 'big_phrase_screen.dart';

// The Khmer phrases screen.
// The user picks a group (chip) and sees the phrases of that group.
// It is a StatefulWidget because the selected group can change.
class PhrasesScreen extends StatefulWidget {
  const PhrasesScreen({super.key});

  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {
  // The group that is selected now. We start with the first group.
  String selectedGroup = phraseGroups[0];

  @override
  Widget build(BuildContext context) {
    // Keep only the phrases of the selected group.
    List<Phrase> groupPhrases = [];
    for (Phrase phrase in phrases) {
      if (phrase.group == selectedGroup) {
        groupPhrases.add(phrase);
      }
    }

    return Scaffold(
      appBar: AppBar(), // adds the back button for us
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Title text
          const Text(
            'Khmer ភាសាខ្មែរ',
            style: TextStyle(fontSize: 14, color: greyColor),
          ),
          const Text(
            'Tap to show',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              color: darkColor,
            ),
          ),
          const Text(
            'Say it, or tap a phrase to show it big to someone.',
            style: TextStyle(fontSize: 15, color: greyColor),
          ),
          const SizedBox(height: 16),

          // Group chips. Wrap moves a chip to the next line if there is no space.
          Wrap(
            spacing: 8,
            children: [
              for (String group in phraseGroups)
                ChoiceChip(
                  label: Text(group),
                  selected: group == selectedGroup,
                  showCheckmark: false,
                  selectedColor: darkColor,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    // White text on the selected chip, dark text on the others.
                    color: group == selectedGroup ? Colors.white : darkColor,
                  ),
                  onSelected: (value) {
                    // setState tells Flutter to draw the screen again.
                    setState(() {
                      selectedGroup = group;
                    });
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),

          // One card for each phrase.
          for (Phrase phrase in groupPhrases)
            Card(
              color: Colors.white,
              elevation: 1,
              margin: const EdgeInsets.symmetric(vertical: 4),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                title: Text(
                  phrase.english,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('"${phrase.sound}"'),
                trailing: Text(
                  phrase.khmer,
                  style: const TextStyle(fontSize: 18, color: darkColor),
                ),
                // Tap a phrase to open it big on a new screen.
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BigPhraseScreen(phrase: phrase),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
