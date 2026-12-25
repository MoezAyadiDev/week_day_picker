import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Open and cancel the picker', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Select a date'), findsOneWidget);

    await tester.tap(find.text('Simple Week Day'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel'), findsNothing);
  });
}
