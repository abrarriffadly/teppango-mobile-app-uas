enum BookingStatus { menunggu, dikonfirmasi, persiapan, selesai, dibatalkan }

class Booking {
  const Booking({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.packageName,
    required this.eventType,
    required this.pax,
    required this.eventDate,
    required this.eventTime,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.totalPrice,
    required this.status,
    this.note = '',
  });

  final String id;
  final String customerName;
  final String phone;
  final String packageName;
  final String eventType;
  final int pax;
  final DateTime eventDate;
  final String eventTime;
  final String address;
  final double latitude;
  final double longitude;
  final int totalPrice;
  final BookingStatus status;
  final String note;

  String get statusLabel => switch (status) {
        BookingStatus.menunggu => 'Menunggu Konfirmasi',
        BookingStatus.dikonfirmasi => 'Dikonfirmasi',
        BookingStatus.persiapan => 'Persiapan',
        BookingStatus.selesai => 'Selesai',
        BookingStatus.dibatalkan => 'Dibatalkan',
      };
}
