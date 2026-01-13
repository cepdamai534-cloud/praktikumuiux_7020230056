import 'package:flutter/material.dart';
import 'package:praktikumuiux_7020230056/screen/splash_screen.dart';
// Import halaman HomePage yang sudah kita buat di Step 2 & 3
// Sesuaikan 'praktikum' dengan nama folder project Anda jika error
import 'screen/home_page.dart';

void main() {
  runApp(MyApp()); // Menjalankan mesin Flutter
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Menghilangkan banner debug di pojok kanan atas
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce Practice',

      // Pengaturan Tema Global (UX: Konsistensi Warna)
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white, // Latar belakang putih bersih
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      // Menentukan halaman utama yang muncul pertama kali
      home: SplashScreen(),
    );
  }
}