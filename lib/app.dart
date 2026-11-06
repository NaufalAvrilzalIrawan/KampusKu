// lib/app.dart
import 'package:flutter/material.dart';

// import 'screens/beranda_screen.dart';
import 'screens/profil_screen.dart';

class KampusKuApp extends StatelessWidget {
  const KampusKuApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KampusKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
      ),
      home: const ProfilScreen(),
    );
  }
}
