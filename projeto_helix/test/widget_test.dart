import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_helix/main.dart';

void main() {
  setUpAll(() async {
    for (final family in ['Poppins', 'LilitaOne']) {
      final loader = FontLoader(family)
        ..addFont(rootBundle.load('assets/fonts/$family-Regular.ttf'));
      if (family == 'Poppins') {
        loader.addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'));
        loader.addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
      }
      await loader.load();
    }
  });

  testWidgets('Study screens render at phone and reference widths', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    for (final size in [
      const Size(283, 540),
      const Size(393, 852),
      const Size(320, 568),
    ]) {
      tester.view.physicalSize = size;
      for (final name in helixScreens.keys) {
        await tester.pumpWidget(
          HelixApp(key: ValueKey('$name-$size'), screen: name),
        );
        await tester.pump(const Duration(milliseconds: 120));
        expect(tester.takeException(), isNull, reason: '$name at $size');
      }
    }
  });

  testWidgets('Concept accordion opens and closes with its supplied content', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const HelixApp(screen: 'concepts'));
    await tester.tap(find.text('O que são cromossomos?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cromossomos são estruturas'), findsOneWidget);
    await tester.tap(find.text('O que são cromossomos?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cromossomos são estruturas'), findsNothing);
  });

  testWidgets('Flashcard has a topic title and advances after review choice', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const HelixApp(screen: 'flashcards'));
    await tester.tap(find.text('O que são cromossomos?'));
    await tester.pumpAndSettle();
    expect(find.text('Cartão 1 de 3'), findsOneWidget);
    await tester.tap(find.text('Não lembrei'));
    await tester.pumpAndSettle();
    expect(find.text('Cartão 2 de 3'), findsOneWidget);
  });

  testWidgets('Login form fields accept user input', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const HelixApp(screen: 'login'));
    expect(find.byType(TextField), findsNWidgets(2));
    await tester.enterText(find.byType(TextField).first, 'aluna@example.com');
    expect(find.text('aluna@example.com'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
