import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/motor_model.dart';

class MotorPage extends StatefulWidget {
  final MotorModel? detail;
  final List<MotorModel>? allMotors;

  const MotorPage({super.key, this.detail, this.allMotors});

  @override
  State<MotorPage> createState() => _MotorPageState();
}

class _MotorPageState extends State<MotorPage>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true; // loading flag
  double _opacity = 0.0; // for fade animation

  @override
  void initState() {
    super.initState();
    // simulasi loading 1 detik lalu fade in konten
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        _isLoading = false;
      });
      Future.delayed(const Duration(milliseconds: 100), () {
        setState(() {
          _opacity = 1.0;
        });
      });
    });
  }

  Future<void> _openMap() async {
    const String latitude = "-6.200000"; // Jakarta
    const String longitude = "106.816666";
    final Uri mapUrl = Uri.parse(
        "https://www.google.com/maps/search/?api=1&query=$latitude,$longitude");

    if (await canLaunchUrl(mapUrl)) {
      await launchUrl(mapUrl, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak bisa membuka Google Maps.';
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Mode daftar semua motor
    if (widget.detail == null && widget.allMotors != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Daftar Motor Honda'),
          backgroundColor: Colors.red.shade700,
        ),
        body: AnimatedOpacity(
          opacity: _opacity,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: widget.allMotors!.length,
            itemBuilder: (context, index) {
              final motor = widget.allMotors![index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (_, __, ___) =>
                          MotorPage(detail: motor),
                      transitionsBuilder:
                          (_, animation, __, child) =>
                              FadeTransition(opacity: animation, child: child),
                    ),
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(2, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Hero(
                          tag: motor.id,
                          child: Image.asset(
                            motor.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(motor.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(motor.price,
                                style: const TextStyle(
                                    color: Colors.red, fontSize: 14)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
    }

    // ✅ Mode detail motor
    final motor = widget.detail!;

    return Scaffold(
      appBar: AppBar(
        title: Text(motor.name),
        backgroundColor: Colors.red.shade700,
        elevation: 3,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Colors.red,
                strokeWidth: 3,
              ),
            )
          : AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Hero(
                      tag: motor.id,
                      child: Image.asset(
                        motor.image,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(16),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            motor.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            motor.price,
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            motor.desc ??
                                "Motor Honda ${motor.name} hadir dengan desain elegan, hemat bahan bakar, dan cocok untuk perjalanan harian maupun jarak jauh.",
                            style:
                                const TextStyle(fontSize: 15, height: 1.5),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _openMap,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green.shade600,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.location_on,
                                color: Colors.white),
                            label: const Text(
                              'Lihat Lokasi Dealer',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade700,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.shopping_cart,
                                color: Colors.white),
                            label: const Text(
                              'Pesan Sekarang',
                              style: TextStyle(
                                  fontSize: 16, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
      backgroundColor: Colors.grey[100],
    );
  }
}
