import 'package:flutter/material.dart';

import '../data.dart';
import '../main.dart';
import 'big_phrase_screen.dart';

class PhrasesScreen extends StatefulWidget {
  const PhrasesScreen({super.key});

  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {
  String selectedGroup = phraseGroups[0];
  String searchText = '';

  // Lets us clear the search box from our code.
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // The phrases to show now. A search looks in every group.
  List<Phrase> getVisiblePhrases() {
    final String search = searchText.trim().toLowerCase();

    if (search.isEmpty) {
      return phrases.where((p) => p.group == selectedGroup).toList();
    }
    return phrases.where((p) {
      return p.english.toLowerCase().contains(search) ||
          p.sound.toLowerCase().contains(search) ||
          p.khmer.contains(search);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<Phrase> visiblePhrases = getVisiblePhrases();

    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Search all phrases',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Wrap moves chips to the next line when there is no space left.
          Wrap(
            spacing: 8,
            children: [
              for (final String group in phraseGroups)
                ChoiceChip(
                  label: Text(group),
                  // No chip is selected during a search.
                  selected: searchText.trim().isEmpty && group == selectedGroup,
                  showCheckmark: false,
                  selectedColor: darkColor,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: searchText.trim().isEmpty && group == selectedGroup
                        ? Colors.white
                        : darkColor,
                  ),
                  onSelected: (value) {
                    setState(() {
                      selectedGroup = group;
                      searchText = '';
                      searchController.clear();
                    });
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (visiblePhrases.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text(
                'No phrase found',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: greyColor),
              ),
            ),
          for (final Phrase phrase in visiblePhrases)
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
