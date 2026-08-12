import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/teppan_package.dart';

class PackageDetailScreen extends StatelessWidget {
  const PackageDetailScreen({super.key, required this.package});

  final TeppanPackage package;

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
    return Scaffold(
      appBar: AppBar(title: Text(package.name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.asset(
              package.imageAsset,
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 22),
          Text(package.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(package.description, style: const TextStyle(fontSize: 16, height: 1.5)),
          const SizedBox(height: 18),
          Text('${currency.format(package.pricePerPax)} / pax', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Theme.of(context).colorScheme.primary)),
          Text('Minimum pemesanan ${package.minimumPax} pax'),
          const SizedBox(height: 22),
          const Text('Sudah termasuk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          ...package.features.map((feature) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.check_circle_outline),
                title: Text(feature),
              )),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.event_available),
            label: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Text('Lanjut ke menu Booking'),
            ),
          ),
        ],
      ),
    );
  }
}
