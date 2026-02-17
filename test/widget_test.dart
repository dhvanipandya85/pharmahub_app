import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharmahub_app/main.dart';

void main() {
  testWidgets('PharmaHub Login Screen Test', (WidgetTester tester) async {

    // Build the app
    await tester.pumpWidget(/*const */PharmaHubApp());

    // Verify Login text is present
    expect(find.text('Login'), findsWidgets);

    // Verify Email field exists
    expect(find.byType(TextFormField), findsNWidgets(2));

    // Verify Login Button exists
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);

    // Enter text into Email and Password fields
    await tester.enterText(find.byType(TextFormField).at(0), 'test@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');

    // Tap Login button
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    // After login, Company List page should appear
    expect(find.text('Pharmaceutical Companies'), findsOneWidget);
  });
}
