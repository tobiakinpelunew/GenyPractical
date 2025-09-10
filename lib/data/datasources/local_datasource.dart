import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalDataSource {
  static const String _businessesKey = 'cached_businesses';

  final SharedPreferences prefs;

  LocalDataSource({required this.prefs});

  Future<void> saveBusinesses(List<Map<String, dynamic>> businesses) async {
    final jsonString = json.encode(businesses);
    await prefs.setString(_businessesKey, jsonString);
  }

  Future<List<Map<String, dynamic>>> getBusinesses() async {
    final jsonString = prefs.getString(_businessesKey);
    if (jsonString == null) return [];

    final List<dynamic> data = json.decode(jsonString);
    return data.cast<Map<String, dynamic>>();
  }

  Future<void> clearCache() async {
    await prefs.remove(_businessesKey);
  }
}
