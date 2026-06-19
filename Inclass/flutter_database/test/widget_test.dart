import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_database/main.dart';

void main() {
  testWidgets('database demo renders its data actions',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('insert'), findsOneWidget);
    expect(find.text('query'), findsOneWidget);
    expect(find.text('update'), findsOneWidget);
    expect(find.text('delete'), findsOneWidget);
    expect(find.text('delete all'), findsOneWidget);
    expect(find.text('query by id'), findsOneWidget);
  });
}
