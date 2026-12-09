import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Import the function to test
import 'package:wypm_apdp/custom_widgets/display_status.dart';

void main() {
  //Widget Testing for Display Status
  testWidgets('displayStatus shows a SnackBar with the correct message',
      (WidgetTester tester) async {
    // Arrange: Create a test widget with a Scaffold and the displayStatus function
    const testMessage = 'Test SnackBar Message';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return Center(
                child: ElevatedButton(
                  onPressed: () {
                    displayStatus(context, testMessage);
                  },
                  child: const Text('Show SnackBar'),
                ),
              );
            },
          ),
        ),
      ),
    );

    // Act: Tap the button to display the SnackBar
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump(); // Triggers the SnackBar
    await tester
        .pump(const Duration(seconds: 1)); // Wait for SnackBar to be visible

    // Assert: Check if the SnackBar is displayed with the correct message
    expect(find.text(testMessage), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
  });
}
