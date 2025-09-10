import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/business.dart';

class BusinessService {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  BusinessService({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  Future<List<Business>> getBusinesses({bool forceRefresh = false}) async {
    try {
      List<Map<String, dynamic>> businessData;

      if (!forceRefresh) {
        final cachedData = await localDataSource.getBusinesses();
        if (cachedData.isNotEmpty) {
          businessData = cachedData;
        } else {
          businessData = await remoteDataSource.fetchBusinesses();
          await localDataSource.saveBusinesses(businessData);
        }
      } else {
        businessData = await remoteDataSource.fetchBusinesses();
        await localDataSource.saveBusinesses(businessData);
      }

      return businessData.map((json) => Business.fromJson(json)).toList();
    } catch (e) {
      final cachedData = await localDataSource.getBusinesses();
      if (cachedData.isNotEmpty) {
        return cachedData.map((json) => Business.fromJson(json)).toList();
      }
      rethrow;
    }
  }
}
