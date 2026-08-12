import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse('https://wa.me/6281234567890?text=Halo%20TeppanGo,%20saya%20ingin%20bertanya%20tentang%20paket.');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(radius: 34, child: Text('TG', style: TextStyle(fontWeight: FontWeight.w800))),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('TeppanGo', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
                        Text('Home Service Teppanyaki'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          ListTile(leading: const Icon(Icons.info_outline), title: const Text('Tentang Aplikasi'), subtitle: const Text('Project UAS Mobile Programming berbasis Flutter.')),
          ListTile(leading: const Icon(Icons.location_city_outlined), title: const Text('Area Layanan'), subtitle: const Text('Data demo: Bandung dan sekitarnya.')),
          ListTile(leading: const Icon(Icons.chat_outlined), title: const Text('Hubungi Marketing'), subtitle: const Text('Buka WhatsApp'), onTap: _openWhatsApp),
          const ListTile(leading: Icon(Icons.security_outlined), title: Text('Keamanan'), subtitle: Text('Tidak menggunakan fingerprint sesuai arahan UAS.')),
          const ListTile(leading: Icon(Icons.code), title: Text('Versi Aplikasi'), subtitle: Text('1.0.0')),
        ],
      ),
    );
  }
}
