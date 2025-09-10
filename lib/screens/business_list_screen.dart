import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/business_provider.dart';
import '../widgets/business_card.dart';
import '../widgets/empty_widget.dart';
import '../widgets/geny_error_widget.dart';
import '../widgets/loading_widget.dart';
import 'business_detail_screen.dart';

class BusinessListScreen extends StatefulWidget {
  const BusinessListScreen({super.key});

  @override
  State<BusinessListScreen> createState() => _BusinessListScreenState();
}

class _BusinessListScreenState extends State<BusinessListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BusinessProvider>().loadBusinesses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Business Directory'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed:
                () => context.read<BusinessProvider>().loadBusinesses(
                  forceRefresh: true,
                ),
          ),
        ],
      ),
      body: Consumer<BusinessProvider>(
        builder: (context, provider, child) {
          final response = provider.response;

          if (response.isLoading) {
            return const LoadingWidget();
          }

          if (response.isError) {
            return GenyErrorWidget(
              message: response.error!,
              onRetry: provider.retry,
            );
          }

          if (response.isEmpty) {
            return const EmptyWidget();
          }

          final businesses = response.data!;

          return RefreshIndicator(
            onRefresh: () async {
              await provider.loadBusinesses(forceRefresh: true);
            },
            child: ListView.builder(
              itemCount: businesses.length,
              itemBuilder: (context, index) {
                final business = businesses[index];
                return BusinessCard(
                  business: business,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                BusinessDetailScreen(business: business),
                      ),
                    );
                  }, //Implement a details screen
                );
              },
            ),
          );
        },
      ),
    );
  }
}
