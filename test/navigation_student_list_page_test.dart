import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wypm_apdp/pages/student_list_page.dart';
import 'package:wypm_apdp/pages/navigation_page.dart';

void main() {
  //Integration Testing for StudentList Page Navigation
  testWidgets('Bottom navigation navigates to StudentListPage on tap',
      (WidgetTester tester) async {
    // Arrange: Create the widget tree with NavigationPage inside a MaterialApp
    await tester.pumpWidget(
      MaterialApp(
        home: const NavigationPage(),
      ),
    );

    // Act: Tap on the third bottom navigation item (List)
    await tester.tap(find.text('List'));
    await tester.pumpAndSettle(); // Wait for the navigation to complete

    // Assert: Verify that StudentListPage is displayed
    expect(find.byType(StudentListPage), findsOneWidget);
  });
}
