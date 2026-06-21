import 'package:flutter/material.dart';

class NotificationTab extends StatelessWidget {
  const NotificationTab({super.key});

  // Data notifikasi contoh (statis), ditampilkan urut dari yang terbaru.
  // Bisa dihubungkan ke collection Firestore terpisah (misal "notifications")
  // jika nantinya dibutuhkan data yang dinamis.
  static final List<Map<String, String>> _notifications = [
    {
      'title': 'Selamat datang di SpaceNews Core!',
      'subtitle': 'Mulai jelajahi berita antariksa terbaru.',
      'time': 'Baru saja',
    },
    {
      'title': 'Berita Headline Hari Ini',
      'subtitle': 'Cek berita terbaru di halaman Home.',
      'time': '1 jam yang lalu',
    },
    {
      'title': 'Tips',
      'subtitle': 'Simpan berita favorit Anda dengan menekan ikon hati.',
      'time': '1 hari yang lalu',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notification')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.notifications)),
            title: Text(item['title']!),
            subtitle: Text(item['subtitle']!),
            trailing: Text(
              item['time']!,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
