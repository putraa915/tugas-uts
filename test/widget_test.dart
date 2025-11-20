import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Sesuaikan dengan nama package kamu di pubspec.yaml
import 'package:dealer_motor_honda/main.dart';

void main() {
  testWidgets('Dealer Motor Honda app loads correctly', (WidgetTester tester) async {
    // Build dan jalankan aplikasi
    await tester.pumpWidget(const DealerMotorHondaApp());

    // Simulasi waktu tunggu agar SplashScreen selesai
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Pastikan teks "Dealer Motor Honda" muncul di AppBar atau halaman utama
    expect(find.textContaining('Dealer Motor Honda'), findsWidgets);

    // Pastikan ada GridView (berisi daftar motor)
    expect(find.byType(GridView), findsOneWidget);

    // Pastikan terdapat beberapa Card (produk motor)
    expect(find.byType(Card), findsWidgets);

    // Pastikan terdapat gambar motor
    expect(find.byType(Image), findsWidgets);
  });
}
