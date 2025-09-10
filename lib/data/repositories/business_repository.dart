import '../models/business.dart';
import '../services/business_service.dart';

class BusinessRepository {
  final BusinessService businessService;

  BusinessRepository({required this.businessService});

  Future<List<Business>> fetchBusinesses({bool forceRefresh = false}) async {
    return await businessService.getBusinesses(forceRefresh: forceRefresh);
  }
}
