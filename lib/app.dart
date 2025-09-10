import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/datasources/local_datasource.dart';
import 'data/datasources/remote_datasource.dart';
import 'data/repositories/business_repository.dart';
import 'data/services/business_service.dart';
import 'providers/business_provider.dart';
import 'screens/business_list_screen.dart';

class MyApp extends StatelessWidget {
  final SharedPreferences sharedPreferences;
  final Dio dio;

  const MyApp({super.key, required this.sharedPreferences, required this.dio});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<RemoteDataSource>(create: (_) => RemoteDataSource(dio: dio)),
        Provider<LocalDataSource>(
          create: (_) => LocalDataSource(prefs: sharedPreferences),
        ),
        Provider<BusinessService>(
          create:
              (context) => BusinessService(
                remoteDataSource: context.read<RemoteDataSource>(),
                localDataSource: context.read<LocalDataSource>(),
              ),
        ),
        Provider<BusinessRepository>(
          create:
              (context) => BusinessRepository(
                businessService: context.read<BusinessService>(),
              ),
        ),
        ChangeNotifierProvider<BusinessProvider>(
          create:
              (context) => BusinessProvider(
                repository: context.read<BusinessRepository>(),
              )..loadBusinesses(),
        ),
      ],
      child: MaterialApp(
        title: 'Business Cards',
        theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
        home: const BusinessListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
