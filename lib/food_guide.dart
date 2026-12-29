import 'data.dart';

// The Food guide. It is not linked to the Food card yet.
// To use it, open home_screen.dart, import '../food_guide.dart',
// and give the Food card this onTap:
//   onTap: () => openScreen(context, const GuideScreen(guide: foodGuide)),

const Guide foodGuide = Guide(
  label: 'Food',
  title: 'Eat like a local',
  subtitle: 'What to try, and how to order it.',
  steps: [
    GuideStep(
      icon: 'assets/icons/food.png',
      title: 'Start with breakfast',
      text:
          'Try bai sach chrouk, grilled pork on rice, or num banh chok, '
          'rice noodles in green fish gravy. About \$1–4 at a street stall. '
          'Go early, before they sell out.',
    ),
    GuideStep(
      icon: 'assets/icons/phnompenh.png',
      title: 'Lunch and dinner',
      text:
          'Fish amok is fish steamed in coconut and herbs. Lok lak is '
          'peppery beef with a lime dip. About \$5–9 in a restaurant, '
          'and less at a market.',
    ),
    GuideStep(
      icon: 'assets/icons/phrases.png',
      title: 'Order in Khmer',
      text:
          'Ask "thlai ponmaan?" for the price, and say "chhnganh" if it is '
          'delicious. Both are in Khmer phrases, under Market & food.',
    ),
    GuideStep(
      icon: 'assets/icons/cash.png',
      title: 'Eat and drink safely',
      text:
          'Do not drink tap water. Buy sealed bottles, and skip ice if you '
          'are not sure about it. Pick a busy stall where the food is '
          'cooked fresh and served hot.',
    ),
  ],
);
