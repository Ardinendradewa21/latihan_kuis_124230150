// lib/main.dart

import 'package:flutter/material.dart';
import 'pages/login_page.dart'; // Import halaman login.

// Fungsi main() adalah titik awal di mana eksekusi aplikasi dimulai.
void main() {
  // runApp() akan mengembang widget yang diberikan dan menampilkannya di layar.
  runApp(const MyApp());
}

// MyApp adalah widget root (akar) dari aplikasi ini.
// Dibuat sebagai StatelessWidget karena propertinya (seperti tema) tidak akan berubah selama runtime.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Metode build() ini mendeskripsikan bagian dari user interface yang diwakili oleh widget ini.
  @override
  Widget build(BuildContext context) {
    // MaterialApp adalah widget yang membungkus sejumlah widget lain yang umum
    // digunakan untuk aplikasi Material Design.
    return MaterialApp(
      // Properti title digunakan oleh sistem operasi untuk mengidentifikasi aplikasi.
      title: 'Movie App',
      // Properti theme digunakan untuk mengatur tema global aplikasi.
      // ThemeData.dark() memberikan tampilan gelap default yang cocok dengan UI kita.
      theme: ThemeData.dark(),
      // Menghilangkan banner "Debug" di pojok kanan atas.
      debugShowCheckedModeBanner: false,
      // Properti home menentukan widget yang akan ditampilkan sebagai halaman utama
      // saat aplikasi pertama kali dijalankan. Kita arahkan ke LoginPage.
      home: const LoginPage(),
    );
  }
}
