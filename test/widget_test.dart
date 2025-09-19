import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dream2skill_app/main.dart';

void main() {
  testWidgets('Welcome screen and navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the welcome screen elements are present.
    expect(find.text('Welcome to Dream2Skill!'), findsOneWidget);
    expect(find.text('Create My Account'), findsOneWidget);
    expect(find.text('I already have an account'), findsOneWidget);

    // Tap the 'Create My Account' button and trigger a frame.
    await tester.tap(find.text('Create My Account'));
    await tester.pumpAndSettle();

    // Verify that we navigated to the account creation screen.
    expect(find.text('Account Creation'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);

    // Navigate back.
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Verify we are back on the welcome screen.
    expect(find.text('Welcome to Dream2Skill!'), findsOneWidget);
  });
}
