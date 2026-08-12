import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../widgets/package_card.dart';
import 'package_detail_screen.dart';

class PackagesScreen extends StatelessWidget {
  const PackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final packages = context.watch<BookingProvider>().packages;
    return Scaffold(
      appBar: AppBar(title: const Text('Paket Teppanyaki', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: packages.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, index) {
          final item = packages[index];
          return PackageCard(
            package: item,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => PackageDetailScreen(package: item)),
            ),
          );
        },
      ),
    );
  }
}
