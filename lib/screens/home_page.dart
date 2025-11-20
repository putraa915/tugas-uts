import 'package:flutter/material.dart';
import '../widgets/header_banner.dart';
import '../widgets/marketing_card.dart';
import '../widgets/motor_card.dart';
import '../models/motor_model.dart';
import 'motor_page.dart';
import 'promo_page.dart';
import 'contact_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<MotorModel> motors = [
    MotorModel(id: 'cbr', name: 'Honda CBR 150R', image: 'assets/images/cbr150r.png', price: 'Rp 85.000.000', short: 'Sport 150cc'),
    MotorModel(id: 'beat', name: 'Honda Beat Street', image: 'assets/images/beat.png', price: 'Rp 18.000.000', short: 'Matic lincah'),
    MotorModel(id: 'pcx', name: 'Honda PCX', image: 'assets/images/pcx.png', price: 'Rp 32.000.000', short: 'Skutik premium'),
    MotorModel(id: 'supra', name: 'Honda Vario', image: 'assets/images/vario.png', price: 'Rp 28.000.000', short: 'Motor Ganteng'),

    MotorModel(id: 'cbr250', name: 'Honda CBR 250RR', image: 'assets/images/CBR250RR.png', price: 'Rp 85.000.000', short: 'Sport 250cc'),
    MotorModel(id: 'cbr500', name: 'Honda CBR500R', image: 'assets/images/CBR500R.jpg', price: 'Rp 120.000.000', short: 'Sport 500cc'),
    MotorModel(id: 'cbrx', name: 'Honda CBR', image: 'assets/images/CBR.jpg', price: 'Rp 55.000.000', short: 'Sport'),
    MotorModel(id: 'beat2', name: 'Honda BEAT', image: 'assets/images/BEAT2.png', price: 'Rp 17.000.000', short: 'Motor irit'),
  ];

  int _navIndex = 0;

  void _onNavTap(int index) {
    if (index == 0) return;

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MotorPage(allMotors: motors)),
      );
    } else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const PromoPage()));
    } else if (index == 3) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactPage()));
    } else if (index == 4) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dealer Motor Honda'),
        backgroundColor: Colors.red,
        centerTitle: true,
        elevation: 4,
      ),

      // ================= BODY =====================
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        children: [
          const HeaderBanner(),
          const SizedBox(height: 12),

          const MarketingCard(),
          const SizedBox(height: 18),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              'Motor Terbaru',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.78,
            ),
            itemCount: motors.length,
            itemBuilder: (context, index) {
              return MotorCard(
                motor: motors[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MotorPage(detail: motors[index]),
                    ),
                  );
                },
              );
            },
          ),

          const SizedBox(height: 20),
        ],
      ),

      // ================= BOTTOM NAV =====================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        onTap: (i) {
          _onNavTap(i);
          setState(() => _navIndex = i);
        },
        selectedItemColor: Colors.red.shade800,
        unselectedItemColor: Colors.grey[700],
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.motorcycle), label: 'Motor'),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Promo'),
          BottomNavigationBarItem(icon: Icon(Icons.phone), label: 'Kontak'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
