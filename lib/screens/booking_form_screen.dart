import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/booking.dart';
import '../models/teppan_package.dart';
import '../providers/booking_provider.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController(text: 'Bandung, Jawa Barat');
  final _note = TextEditingController();

  TeppanPackage? _selectedPackage;
  String _eventType = 'Family Gathering';
  DateTime _eventDate = DateTime.now().add(const Duration(days: 7));
  TimeOfDay _eventTime = const TimeOfDay(hour: 18, minute: 0);
  int _pax = 20;
  double _latitude = -6.9175;
  double _longitude = 107.6191;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _openGoogleMaps() async {
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$_latitude,$_longitude');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google Maps tidak dapat dibuka.')));
    }
  }

  Future<void> _pickDate() async {
    final result = await showDatePicker(
      context: context,
      initialDate: _eventDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (result != null) setState(() => _eventDate = result);
  }

  Future<void> _pickTime() async {
    final result = await showTimePicker(context: context, initialTime: _eventTime);
    if (result != null) setState(() => _eventTime = result);
  }

  void _saveBooking() {
    if (!_formKey.currentState!.validate() || _selectedPackage == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lengkapi data dan pilih paket.')));
      return;
    }

    final package = _selectedPackage!;
    final booking = Booking(
      id: 'TG-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      customerName: _name.text.trim(),
      phone: _phone.text.trim(),
      packageName: package.name,
      eventType: _eventType,
      pax: _pax,
      eventDate: _eventDate,
      eventTime: _eventTime.format(context),
      address: _address.text.trim(),
      latitude: _latitude,
      longitude: _longitude,
      totalPrice: package.estimateFor(_pax),
      status: BookingStatus.menunggu,
      note: _note.text.trim(),
    );

    context.read<BookingProvider>().addBooking(booking);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking berhasil disimpan.')));
    _formKey.currentState!.reset();
    _name.clear();
    _phone.clear();
    _note.clear();
  }

  @override
  Widget build(BuildContext context) {
    final packages = context.watch<BookingProvider>().packages;
    _selectedPackage ??= packages.first;
    if (_pax < _selectedPackage!.minimumPax) _pax = _selectedPackage!.minimumPax;
    final estimate = _selectedPackage!.estimateFor(_pax);
    final currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(title: const Text('Buat Booking', style: TextStyle(fontWeight: FontWeight.w800))),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            DropdownButtonFormField<TeppanPackage>(
              value: _selectedPackage,
              decoration: const InputDecoration(labelText: 'Pilih paket'),
              items: packages.map((item) => DropdownMenuItem(value: item, child: Text(item.name))).toList(),
              onChanged: (value) => setState(() {
                _selectedPackage = value;
                if (value != null && _pax < value.minimumPax) _pax = value.minimumPax;
              }),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nama pelanggan'),
              validator: (value) => value == null || value.trim().isEmpty ? 'Nama wajib diisi' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Nomor WhatsApp'),
              validator: (value) => value == null || value.trim().length < 9 ? 'Nomor tidak valid' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _eventType,
              decoration: const InputDecoration(labelText: 'Jenis acara'),
              items: ['Family Gathering', 'Ulang Tahun', 'Arisan', 'Wedding', 'Corporate Event']
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => _eventType = value ?? _eventType),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: OutlinedButton.icon(onPressed: _pickDate, icon: const Icon(Icons.calendar_month), label: Text(DateFormat('dd MMM yyyy', 'id_ID').format(_eventDate)))),
                const SizedBox(width: 10),
                Expanded(child: OutlinedButton.icon(onPressed: _pickTime, icon: const Icon(Icons.schedule), label: Text(_eventTime.format(context)))),
              ],
            ),
            const SizedBox(height: 12),
            Text('Jumlah tamu: $_pax pax', style: const TextStyle(fontWeight: FontWeight.w700)),
            Slider(
              value: _pax.toDouble(),
              min: _selectedPackage!.minimumPax.toDouble(),
              max: 150,
              divisions: 26,
              label: '$_pax pax',
              onChanged: (value) => setState(() => _pax = value.round()),
            ),
            TextFormField(
              controller: _address,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Alamat acara'),
              validator: (value) => value == null || value.trim().isEmpty ? 'Alamat wajib diisi' : null,
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _openGoogleMaps,
              icon: const Icon(Icons.map_outlined),
              label: const Text('Buka titik lokasi di Google Maps'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _note,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Catatan tambahan (opsional)'),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Estimasi total', style: TextStyle(fontWeight: FontWeight.w700)),
                    Text(currency.format(estimate), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.primary)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _saveBooking,
              icon: const Icon(Icons.check_circle_outline),
              label: const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Text('Konfirmasi Booking')),
            ),
          ],
        ),
      ),
    );
  }
}
