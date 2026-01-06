import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:pro_6/login_page.dart'; // change app name if needed

void main() {
  testWidgets('Login page loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: LoginPage(),
      ),
    );

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
