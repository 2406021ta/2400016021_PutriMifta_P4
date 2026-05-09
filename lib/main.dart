// ============================================================
// main.dart
// Entry point aplikasi CafeKu
// Fungsi: Menginisialisasi aplikasi Flutter dan menentukan
//         tema warna utama (coklat/cream), serta halaman awal
// ============================================================

import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const CafeKuApp());
}

class CafeKuApp extends StatelessWidget {
  const CafeKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CafeKu',
      debugShowCheckedModeBanner: false,

      // Tema utama dengan warna cafe (coklat & cream)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6F4E37), // Coklat kopi
          primary: const Color(0xFF6F4E37),
          secondary: const Color(0xFFD4A96A), // Coklat muda / caramel
          background: const Color(0xFFFDF6EC), // Cream
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFFDF6EC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6F4E37),
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6F4E37),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF6F4E37),
            side: const BorderSide(color: Color(0xFF6F4E37), width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFF6F4E37), width: 2),
          ),
          labelStyle: const TextStyle(color: Color(0xFF6F4E37)),
        ),
        useMaterial3: true,
      ),

      home: const HomePage(),
    );
  }
}