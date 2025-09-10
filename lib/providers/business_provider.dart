import 'package:flutter/foundation.dart';

import '../data/models/api_response.dart';
import '../data/models/business.dart';
import '../data/repositories/business_repository.dart';

class BusinessProvider with ChangeNotifier {
  final BusinessRepository repository;

  ApiResponse<List<Business>> _response = ApiResponse();
  ApiResponse<List<Business>> get response => _response;

  BusinessProvider({required this.repository});

  Future<void> loadBusinesses({bool forceRefresh = false}) async {
    _response = ApiResponse.loading();
    notifyListeners();

    try {
      final businesses = await repository.fetchBusinesses(
        forceRefresh: forceRefresh,
      );
      _response = ApiResponse.success(businesses);
    } catch (e) {
      _response = ApiResponse.error(e.toString());
    }

    notifyListeners();
  }

  void retry() {
    loadBusinesses(forceRefresh: true);
  }
}
