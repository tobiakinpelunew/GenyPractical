//A simple test that verifies the app loads and displays the business list screen

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geny_practical/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App loads and displays business list screen', (
    WidgetTester tester,
  ) async {
    // Mock SharedPreferences
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    // Build our app
    await tester.pumpWidget(MyApp(sharedPreferences: prefs, dio: Dio()));

    // Verify the app bar title is displayed
    expect(find.text('Business Cards'), findsOneWidget);

    // Verify loading indicator is shown initially
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
