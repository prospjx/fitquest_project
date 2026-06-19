import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculatorapp/main.dart';

void main() {
  Future<void> tapButton(WidgetTester tester, String text) async {
    await tester.tap(find.widgetWithText(ElevatedButton, text));
    await tester.pump();
  }

  testWidgets('calculator ignores empty-operation taps without crashing',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    for (final button in ['+-', '<', '+', '-', '*', '/', '=']) {
      await tapButton(tester, button);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('calculator accepts decimals and evaluates safely',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    for (final button in ['.', '5', '+', '1', '.', '5', '=']) {
      await tapButton(tester, button);
      expect(tester.takeException(), isNull);
    }

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text && widget.data == '2' && widget.style?.fontSize == 48,
      ),
      findsOneWidget,
    );
  });
}
