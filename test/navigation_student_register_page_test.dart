import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wypm_apdp/pages/student_register_page.dart';
import 'package:wypm_apdp/pages/navigation_page.dart';

void main() {
  //Integration Testing for StudentRegister Page Navigation
  testWidgets('Bottom navigation navigates to StudentRegisterPage on tap',
      (WidgetTester tester) async {
    // Arrange: Create the widget tree with NavigationPage inside a MaterialApp
    await tester.pumpWidget(
      MaterialApp(
        home: const NavigationPage(),
      ),
    );

    // Act: Tap on the second bottom navigation item (Learners)
    await tester.tap(find.text('Learners'));
    await tester.pumpAndSettle(); // Wait for the navigation to complete

    // Assert: Verify that StudentRegisterPage is displayed
    expect(find.byType(StudentRegisterPage), findsOneWidget);
  });
}
