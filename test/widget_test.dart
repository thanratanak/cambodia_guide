import 'package:cambodia_guide/main.dart';
import 'package:cambodia_guide/screens/big_phrase_screen.dart';
import 'package:cambodia_guide/screens/guide_screen.dart';
import 'package:cambodia_guide/screens/home_screen.dart';
import 'package:cambodia_guide/screens/phrases_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Starts the app on a small phone. A layout overflow makes a test fail.
Future<void> startApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(320, 568);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const CambodiaGuideApp());
}

Future<void> openPhrases(WidgetTester tester) async {
  await startApp(tester);
  await tester.tap(find.text('Khmer phrases'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Guide cards open the right guide', (tester) async {
    await startApp(tester);
    await tester.tap(find.text('Just landed'));
    await tester.pumpAndSettle();
    expect(find.byType(GuideScreen), findsOneWidget);
    expect(find.text('At the airport'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Getting around'));
    await tester.pumpAndSettle();
    expect(find.text('Ride, bus or ferry'), findsOneWidget);
  });

  testWidgets('SOON cards do nothing', (tester) async {
    await startApp(tester);
    expect(find.text('SOON'), findsNWidgets(3));
    await tester.tap(find.text('Food'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('Home scrolls to the credit line', (tester) async {
    await startApp(tester);
    await tester.scrollUntilVisible(
      find.textContaining('Daertam'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Daertam'), findsOneWidget);
  });

  testWidgets('Chips change the list', (tester) async {
    await openPhrases(tester);
    expect(find.byType(PhrasesScreen), findsOneWidget);
    expect(find.text('Hello (polite)'), findsOneWidget);

    await tester.tap(find.text('In a tuk-tuk'));
    await tester.pumpAndSettle();
    expect(find.text('Stop here'), findsOneWidget);
    expect(find.text('Hello (polite)'), findsNothing);
  });

  testWidgets('Search looks in all groups, and a chip clears it', (
    tester,
  ) async {
    await openPhrases(tester);
    await tester.enterText(find.byType(TextField), 'WATER');
    await tester.pumpAndSettle();
    expect(find.text('Water'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No phrase found'), findsOneWidget);

    await tester.tap(find.text('Greetings'));
    await tester.pumpAndSettle();
    expect(find.text('zzz'), findsNothing);
    expect(find.text('Hello (polite)'), findsOneWidget);
  });

  testWidgets('A phrase opens big and closes', (tester) async {
    await openPhrases(tester);
    await tester.ensureVisible(find.text('Hello (polite)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hello (polite)'));
    await tester.pumpAndSettle();
    expect(find.byType(BigPhraseScreen), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(BigPhraseScreen), findsNothing);
    expect(find.byType(PhrasesScreen), findsOneWidget);
  });
}
