// All the text in the app is in this file.
// To change a price or add a phrase, edit it here.

// One step of a guide, for example "Get a SIM card".
class GuideStep {
  final String icon; // picture in assets/icons
  final String title;
  final String text;

  const GuideStep({
    required this.icon,
    required this.title,
    required this.text,
  });
}

// A guide is a list of steps with a title, for example "At the airport".
class Guide {
  final String label; // small text above the title
  final String title;
  final String subtitle;
  final List<GuideStep> steps;

  const Guide({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.steps,
  });
}

// One Khmer phrase with its English meaning and how to say it.
class Phrase {
  final String group; // which chip it belongs to
  final String english;
  final String sound; // how to say it
  final String khmer;

  const Phrase(this.group, this.english, this.sound, this.khmer);
}

// Guide 1: shown when you tap "Just landed".
const Guide airportGuide = Guide(
  label: 'Just landed',
  title: 'At the airport',
  subtitle: 'Three things to do before you leave.',
  steps: [
    GuideStep(
      icon: 'assets/icons/sim.png',
      title: 'Get a SIM card',
      text:
          'Smart, Cellcard and Metfone all have good service. '
          'A plan costs about \$5–20. Check that it works before you go.',
    ),
    GuideStep(
      icon: 'assets/icons/cash.png',
      title: 'Cash and riel',
      text:
          'Many shops take QR payments, and visitors can use the Bakong '
          'Tourists app. Keep some small cash too. \$1 is about 4,000 riel.',
    ),
    GuideStep(
      icon: 'assets/icons/bus.png',
      title: 'Airport to city',
      text:
          'The shuttle bus from Techo airport is the cheapest, about \$0.50. '
          'Grab or PassApp costs \$10–20 and takes 45–60 minutes.',
    ),
  ],
);

// Guide 2: shown when you tap "Getting around".
const Guide transportGuide = Guide(
  label: 'Getting around',
  title: 'Ride, bus or ferry',
  subtitle: 'In the city, and on to the next one.',
  steps: [
    GuideStep(
      icon: 'assets/icons/rideapp.png',
      title: 'Ride apps',
      text:
          'Grab, Tada and PassApp show the price before you ride. '
          'In a small town, agree on the price with the tuk-tuk driver first.',
    ),
    GuideStep(
      icon: 'assets/icons/ferry.png',
      title: 'Bus, train and ferry',
      text:
          'Book a seat online with BookMe+ or redBus. Phnom Penh to '
          'Siem Reap by bus is about \$12–18 and takes 5–6 hours.',
    ),
  ],
);

// The chips on the phrases screen.
const List<String> phraseGroups = [
  'Greetings',
  'In a tuk-tuk',
  'Market & food',
  'Numbers',
];

// All phrases. Each one says which group (chip) it is in.
const List<Phrase> phrases = [
  Phrase('Greetings', 'Hello (polite)', 'chum reap suor', 'ជំរាបសួរ'),
  Phrase('Greetings', 'Hi', 'suo-sdey', 'សួស្តី'),
  Phrase('Greetings', 'Thank you', 'or kun', 'អរគុណ'),
  Phrase('Greetings', 'Sorry / excuse me', 'som toh', 'សូមទោស'),
  Phrase('Greetings', 'Yes (man / woman)', 'baat / jaa', 'បាទ / ចាស'),
  Phrase('Greetings', 'No', 'te', 'ទេ'),
  Phrase('Greetings', 'Goodbye', 'lea haey', 'លាហើយ'),
  Phrase('In a tuk-tuk', 'Stop here', 'chhob ti nih', 'ឈប់ទីនេះ'),
  Phrase('In a tuk-tuk', 'Turn left', 'bot chhveng', 'បត់ឆ្វេង'),
  Phrase('In a tuk-tuk', 'Turn right', 'bot sdam', 'បត់ស្ដាំ'),
  Phrase('In a tuk-tuk', 'Go straight', 'tov trong', 'ទៅត្រង់'),
  Phrase('Market & food', 'How much?', 'thlai ponmaan?', 'ថ្លៃប៉ុន្មាន?'),
  Phrase('Market & food', 'Too expensive', 'thlai pek', 'ថ្លៃពេក'),
  Phrase('Market & food', 'Water', 'teuk', 'ទឹក'),
  Phrase('Market & food', 'Delicious!', 'chhnganh', 'ឆ្ងាញ់'),
  Phrase('Numbers', '1', 'muoy', 'មួយ'),
  Phrase('Numbers', '2', 'pii', 'ពីរ'),
  Phrase('Numbers', '3', 'bei', 'បី'),
  Phrase('Numbers', '5', 'pram', 'ប្រាំ'),
  Phrase('Numbers', '10', 'dop', 'ដប់'),
  Phrase('Numbers', '100', 'muoy roy', 'មួយរយ'),
];
