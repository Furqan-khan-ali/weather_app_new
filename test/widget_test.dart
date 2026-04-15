import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:weather_app_new/main.dart';

void main() {
  testWidgets('Weather app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WeatherApp());

    // Wait for splash screen animation
    await tester.pump(const Duration(seconds: 1));

    // Verify that splash screen is displayed
    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('By Furqan'), findsOneWidget);
  });
}
