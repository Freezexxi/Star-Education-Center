import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wypm_apdp/pages/home_page.dart';
import 'package:wypm_apdp/pages/navigation_page.dart';

void main() {
  //Integration Testing for Home Page Navigation
  testWidgets('Bottom navigation starts with HomePage',
      (WidgetTester tester) async {
    // Arrange: Create the widget tree with NavigationPage inside a MaterialApp
    await tester.pumpWidget(
      MaterialApp(
        home: const NavigationPage(),
      ),
    );

    // Assert: HomePage should be the initial screen
    expect(find.byType(HomePage), findsOneWidget);
  });
}
