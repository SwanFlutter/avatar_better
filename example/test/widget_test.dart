import 'package:avatar_better/avatar_better.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('example app renders the avatar list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // The example list builds one Avatar per entry.
    expect(find.byType(Avatar), findsWidgets);
    expect(find.text('A avatar 1 '), findsWidgets);
  });
}
