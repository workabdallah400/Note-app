import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kr/main.dart';

void main() {
  testWidgets('adds a note and shows it in the list',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const NotesApp());
    // Splash screen waits two seconds before opening the home screen.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Notes'), findsOneWidget);
    expect(find.textContaining('No notes yet'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Shopping');
    await tester.enterText(find.byType(TextField).at(1), 'Milk and eggs');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Note'));
    await tester.pumpAndSettle();

    expect(find.text('Shopping'), findsOneWidget);
    expect(find.text('Milk and eggs'), findsOneWidget);
  });
}
