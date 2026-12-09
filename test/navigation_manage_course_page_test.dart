import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wypm_apdp/pages/manage_course_page.dart';
import 'package:wypm_apdp/pages/navigation_page.dart';

void main() {
  //Integration Testing for ManageCourse Page Navigation
  testWidgets('Bottom navigation navigates to ManageCoursePage on tap',
      (WidgetTester tester) async {
    // Arrange: Create the widget tree with NavigationPage inside a MaterialApp
    await tester.pumpWidget(
      MaterialApp(
        home: const NavigationPage(),
      ),
    );

    // Act: Tap on the fourth bottom navigation item (Manage Courses)
    await tester.tap(find.text('Manage Courses'));
    await tester.pumpAndSettle(); // Wait for the navigation to complete

    // Assert: Verify that ManageCoursePage is displayed
    expect(find.byType(ManageCoursePage), findsOneWidget);
  });
}
