import 'package:flutter/material.dart';

class PromoPage extends StatelessWidget {
  const PromoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final promos = [
      {'title': 'Diskon Servis 20%', 'desc': 'Diskon khusus untuk 3 bulan ke depan', 'img': 'assets/images/promo1.png'},
      {'title': 'DP Ringan', 'desc': 'Program kredit DP ringan untuk pelajar & pekerja', 'img': 'assets/images/promo2.png'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Promo'), backgroundColor: Colors.red.shade700),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: promos.length,
        itemBuilder: (context, i) {
          final p = promos[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Column(
              children: [
                Image.asset(p['img']!, fit: BoxFit.cover),
                ListTile(
                  title: Text(p['title']!),
                  subtitle: Text(p['desc']!),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
