import 'package:flutter/foundation.dart';

import '../models/booking.dart';
import '../models/teppan_package.dart';

class BookingProvider extends ChangeNotifier {
  final List<TeppanPackage> packages = const [
    TeppanPackage(
      id: 'family',
      name: 'Family Grill',
      description: 'Paket hangat untuk makan bersama keluarga di rumah.',
      minimumPax: 20,
      pricePerPax: 75000,
      emoji: '🍱',
      imageAsset: 'assets/images/package_family.jpg',
      features: ['Chef & helper', 'Live cooking', 'Peralatan masak', 'Meja saji'],
    ),
    TeppanPackage(
      id: 'celebration',
      name: 'Celebration Feast',
      description: 'Pilihan untuk ulang tahun, arisan, dan acara spesial.',
      minimumPax: 30,
      pricePerPax: 85000,
      emoji: '🎉',
      imageAsset: 'assets/images/package_celebration.jpg',
      features: ['Chef & helper', 'Live cooking show', 'Dekor meja sederhana', 'Peralatan makan'],
    ),
    TeppanPackage(
      id: 'corporate',
      name: 'Corporate Teppan',
      description: 'Paket praktis untuk gathering dan acara perusahaan.',
      minimumPax: 50,
      pricePerPax: 95000,
      emoji: '🏢',
      imageAsset: 'assets/images/package_corporate.jpg',
      features: ['Tim operasional', '2 titik grill', 'Koordinasi acara', 'Laporan pesanan'],
    ),
  ];

  final List<Booking> _bookings = [
    Booking(
      id: 'TG-1001',
      customerName: 'Alya Putri',
      phone: '081234567890',
      packageName: 'Family Grill',
      eventType: 'Family Gathering',
      pax: 20,
      eventDate: DateTime(2026, 8, 10),
      eventTime: '18:30',
      address: 'Bandung, Jawa Barat',
      latitude: -6.9175,
      longitude: 107.6191,
      totalPrice: 1500000,
      status: BookingStatus.dikonfirmasi,
    ),
    Booking(
      id: 'TG-1002',
      customerName: 'Dimas Pratama',
      phone: '081298765432',
      packageName: 'Celebration Feast',
      eventType: 'Ulang Tahun',
      pax: 35,
      eventDate: DateTime(2026, 8, 18),
      eventTime: '17:00',
      address: 'Jakarta Selatan',
      latitude: -6.2615,
      longitude: 106.8106,
      totalPrice: 2975000,
      status: BookingStatus.menunggu,
    ),
  ];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  int get totalBookings => _bookings.length;
  int get totalRevenue => _bookings.fold(0, (sum, item) => sum + item.totalPrice);
  double get averageBooking => _bookings.isEmpty ? 0 : totalRevenue / _bookings.length;
  int get highestBooking => _bookings.isEmpty
      ? 0
      : _bookings.map((e) => e.totalPrice).reduce((a, b) => a > b ? a : b);
  int get lowestBooking => _bookings.isEmpty
      ? 0
      : _bookings.map((e) => e.totalPrice).reduce((a, b) => a < b ? a : b);

  void addBooking(Booking booking) {
    _bookings.insert(0, booking);
    notifyListeners();
  }
}
