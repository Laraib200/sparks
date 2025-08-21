import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Get Started button is present', (WidgetTester tester) async {
    // Load the app
    await tester.pumpWidget(SparkleApp()); // removed const here

    // Wait for the initial frame (e.g. SplashScreen delay)
    await tester.pumpAndSettle();

    // Find the Get Started button
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward_ios), findsOneWidget);
  });
}
