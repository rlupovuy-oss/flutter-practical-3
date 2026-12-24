import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_03_flutter/main.dart';

void main() {
  testWidgets('Counter increments without losing entered text', (tester) async {
    await tester.pumpWidget(const HelloApp());
    await tester.enterText(find.byKey(const Key('message')), 'Hello Flutter');
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byKey(const Key('increment')));
      await tester.pump();
    }
    expect(find.text('Лічильник: 3'), findsOneWidget);
    expect(find.text('Hello Flutter'), findsWidgets);
    await tester.tap(find.byKey(const Key('reset')));
    await tester.pump();
    expect(find.text('Лічильник: 0'), findsOneWidget);
    final field = tester.widget<TextField>(find.byKey(const Key('message')));
    expect(field.controller?.text, '');
  });

  testWidgets('Screen is built correctly', (tester) async {
    await tester.pumpWidget(const HelloApp());
    expect(find.text('Дослідження Hot Reload'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
