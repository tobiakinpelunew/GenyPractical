import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class RemoteDataSource {
  final Dio dio;

  RemoteDataSource({required this.dio});

  Future<List<Map<String, dynamic>>> fetchBusinesses() async {
    try {
      //Simulate online fetch with a delay
      await Future.delayed(const Duration(seconds: 2));

      final String response = await rootBundle.loadString(
        'assets/data/businesses.json',
      );
      final List<dynamic> data = await json.decode(response);

      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      throw Exception('Failed to load businesses: $e');
    }
  }
}
