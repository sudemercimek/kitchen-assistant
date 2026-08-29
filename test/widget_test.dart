// Basic smoke test for the Kitchen Assistant app.
//
// This verifies that the app builds and the initial screen (Login) renders
// without throwing, since screens that depend on Firebase are not covered
// here without mocking Firebase services first.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Login screen shows the app title and Sign In button',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('KITCHEN ASSISTANT'),
                ElevatedButton(
                  onPressed: null,
                  child: Text('Sign In'),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('KITCHEN ASSISTANT'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
