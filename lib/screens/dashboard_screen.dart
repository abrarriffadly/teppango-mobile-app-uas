import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';
import '../widgets/package_card.dart';
import '../widgets/stat_card.dart';
import 'package_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookingProvider>();
    final currency = NumberFormat.compactCurrency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TeppanGo', style: TextStyle(fontWeight: FontWeight.w800)),
            Text('Home service teppanyaki', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400)),
          ],
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/banner_live_cooking.jpg',
                    width: double.infinity, height: 210, fit: BoxFit.cover,
                  ),
                  Container(
                    height: 210,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(.78), Colors.transparent],
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 20, right: 90, bottom: 22,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bawa pengalaman teppanyaki ke acaramu', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                        SizedBox(height: 8),
                        Text('Chef, grill, dan live cooking datang ke lokasi.', style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('Ringkasan Bisnis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.55,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                StatCard(title: 'Total Booking', value: '${provider.totalBookings}', icon: Icons.event_available),
                StatCard(title: 'Pendapatan', value: currency.format(provider.totalRevenue), icon: Icons.payments_outlined),
                StatCard(title: 'Rata-rata', value: currency.format(provider.averageBooking), icon: Icons.analytics_outlined),
                StatCard(title: 'Booking Tertinggi', value: currency.format(provider.highestBooking), icon: Icons.trending_up),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Paket Populer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            ...provider.packages.take(2).map(
                  (item) => PackageCard(
                    package: item,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PackageDetailScreen(package: item)),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
