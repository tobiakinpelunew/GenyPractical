import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geny_practical/data/models/business.dart';
import 'package:geny_practical/widgets/business_card.dart';

void main() {
  testWidgets('BusinessCard displays business information correctly', (
    WidgetTester tester,
  ) async {
    final testBusiness = Business(
      id: 'test_123',
      name: 'Test Business',
      location: 'Test City',
      contactNumber: '+1234567890',
      lastUpdated: DateTime.now(),
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: BusinessCard(business: testBusiness))),
    );

    expect(find.text('Test Business'), findsOneWidget);
    expect(find.text('Test City'), findsOneWidget);
    expect(find.text('+1234567890'), findsOneWidget);
  });
}
