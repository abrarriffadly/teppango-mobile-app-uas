import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/booking.dart';
import '../providers/booking_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  Color _statusColor(BookingStatus status) => switch (status) {
        BookingStatus.menunggu => Colors.orange,
        BookingStatus.dikonfirmasi => Colors.blue,
        BookingStatus.persiapan => Colors.purple,
        BookingStatus.selesai => Colors.green,
        BookingStatus.dibatalkan => Colors.red,
      };

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingProvider>().bookings;
    final currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Booking', style: TextStyle(fontWeight: FontWeight.w800))),
      body: bookings.isEmpty
          ? const Center(child: Text('Belum ada booking.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: bookings.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, index) {
                final item = bookings[index];
                final statusColor = _statusColor(item.status);
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(item.packageName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(color: statusColor.withValues(alpha: .12), borderRadius: BorderRadius.circular(20)),
                              child: Text(item.statusLabel, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text('${item.customerName} • ${item.pax} pax'),
                        Text('${DateFormat('dd MMM yyyy', 'id_ID').format(item.eventDate)} • ${item.eventTime}'),
                        const SizedBox(height: 8),
                        Text(currency.format(item.totalPrice), style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w800)),
                        const Divider(height: 24),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 18),
                            const SizedBox(width: 6),
                            Expanded(child: Text(item.address, maxLines: 1, overflow: TextOverflow.ellipsis)),
                            TextButton(
                              onPressed: () => launchUrl(
                                Uri.parse('https://www.google.com/maps/search/?api=1&query=${item.latitude},${item.longitude}'),
                                mode: LaunchMode.externalApplication,
                              ),
                              child: const Text('Maps'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
