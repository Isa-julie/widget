import 'package:flutter_test/flutter_test.dart';

import 'package:mobile_app/main.dart';

void main() {
  testWidgets('Overlay demo renders trigger buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const OverlayDemoApp());

    // Verify the main screen renders with the three overlay buttons
    expect(find.text('Overlay Widget'), findsOneWidget);
    expect(find.text('Info Overlay'), findsOneWidget);
    expect(find.text('Confirmation Overlay'), findsOneWidget);
    expect(find.text('Success Overlay'), findsOneWidget);
  });

  testWidgets('Tapping Info Overlay shows overlay popup', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const OverlayDemoApp());

    // Tap the info overlay button
    await tester.tap(find.text('Info Overlay'));
    await tester.pumpAndSettle();

    // The overlay popup should appear
    expect(find.text('What is an Overlay?'), findsOneWidget);
    expect(find.text('Got it!'), findsOneWidget);
  });
}
