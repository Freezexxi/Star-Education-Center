import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wypm_apdp/custom_widgets/refresh_button.dart';

void main() {
  //Widget Testing for Refresh Button
  testWidgets('RefreshButton is displayed and can be tapped',
      (WidgetTester tester) async {
    bool refreshFunctionCalled = false;

    // Arrange: Build the widget with a mock refresh function
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RefreshButton(
            refreshFunction: () {
              refreshFunctionCalled = true;
            },
          ),
        ),
      ),
    );
    // Assert: Check if the RefreshButton is displayed
    expect(find.byType(IconButton), findsOneWidget);
    expect(find.byIcon(Icons.refresh_sharp), findsOneWidget);

    // Act: Tap the RefreshButton
    await tester.tap(find.byIcon(Icons.refresh_sharp));
    await tester.pumpAndSettle(); // Wait for the action to complete

    // Assert: Check if the refresh function was called
    expect(refreshFunctionCalled, isTrue);
  });
}
