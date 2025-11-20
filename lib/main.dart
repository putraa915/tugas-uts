import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const DealerMotorHondaApp());
}

class DealerMotorHondaApp extends StatelessWidget {
  const DealerMotorHondaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dealer Motor Honda',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: const Color(0xFFF8F8FA),
        textTheme: Theme.of(context).textTheme.apply(bodyColor: Colors.black87),
      ),
      home: const SplashScreen(),
    );
  }
}
