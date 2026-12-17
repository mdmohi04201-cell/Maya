import 'package:flutter/material.dart';
import 'home_dashboard.dart';

void main() {
  runApp(const MayaApp());
}

class MayaApp extends StatelessWidget {
  const MayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'মায়া (Maya)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF008080),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF008080),
          secondary: const Color(0xFFFF758F),
          surface: const Color(0xFFF8F9FA),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const RoleLoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF008080),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_rounded, size: 80, color: Color(0xFFFF758F)),
            SizedBox(height: 16),
            Text('মায়া', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('মা ও শিশুর নিরাপদ আশ্রয়', style: TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class RoleLoginScreen extends StatelessWidget {
  const RoleLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('মায়া - অ্যাকাউন্ট নির্বাচন'),
        backgroundColor: const Color(0xFF008080),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('আপনার পরিচয় অনুযায়ী প্রবেশ করুন:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            _roleButton(context, 'মা ও পরিবার (সাধারণ ব্যবহারকারী)', Icons.pregnant_woman_rounded, const Color(0xFF008080), 'mom'),
            const SizedBox(height: 14),
            _roleButton(context, 'ফার্মেসি ব্যবসায়ী (দোকান ON/OFF ও ঔষধ)', Icons.local_pharmacy_rounded, const Color(0xFFFF758F), 'pharmacy'),
            const SizedBox(height: 14),
            _roleButton(context, 'বিশেষজ্ঞ ডাক্তার (Verified Doctor)', Icons.medical_services_rounded, Colors.teal.shade700, 'doctor'),
          ],
        ),
      ),
    );
  }

  Widget _roleButton(BuildContext context, String title, IconData icon, Color color, String role) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        icon: Icon(icon, size: 28),
        label: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomeDashboard(userRole: role)),
          );
        },
      ),
    );
  }
}

