// Basic widget test for Metro Guide app

import 'package:flutter_test/flutter_test.dart';
import 'package:metro_gide/main.dart';

void main() {
  testWidgets('App loads and shows splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MetroGuideApp());

    // Verify the app name appears on the splash screen
    expect(find.text('Metro Guide'), findsOneWidget);
  });
}
