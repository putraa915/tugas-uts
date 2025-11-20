import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Marketing'), backgroundColor: Colors.red.shade700),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: ClipOval(child: Image.asset('assets/images/pp.png', width: 56, height: 56, fit: BoxFit.cover)),
                title: const Text('Ekaa Wijaya Saputra'),
                subtitle: const Text('Marketing Executive'),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Kami siap membantu pemesanan, kredit, dan layanan aftersales.'),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: const [
                  ListTile(title: Text('Jam Operasional'), subtitle: Text('Senin - Sabtu, 08:00 - 17:00')),
                  Divider(height: 0),
                  ListTile(title: Text('Email'), subtitle: Text('ekaawijayasaputra@gmail.co.id')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
