// lib/pages/login_page.dart

// Mengimpor paket-paket yang diperlukan.
import 'package:flutter/material.dart';
import 'home_page.dart'; // Import halaman home untuk navigasi.

// LoginPage adalah StatefulWidget karena kita perlu mengelola state dari TextField.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // GlobalKey digunakan untuk memvalidasi Form.
  final _formKey = GlobalKey<FormState>();

  // TextEditingController untuk mengambil nilai dari TextField.
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Fungsi yang dieksekusi saat tombol login ditekan.
  void _login() {
    // Memeriksa apakah input pada form valid.
    if (_formKey.currentState!.validate()) {
      // Dummy validation: username 'user' dan password '12345'.
      if (_usernameController.text == 'Faqih' &&
          _passwordController.text == '150') {
        // Jika berhasil, navigasi ke HomePage.
        // Navigator.pushReplacement mengganti halaman saat ini dengan halaman baru,
        // sehingga pengguna tidak bisa kembali ke halaman login.
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      } else {
        // Jika gagal, tampilkan SnackBar dengan pesan error.
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Username atau password salah!'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Membersihkan controller saat widget tidak lagi digunakan untuk menghindari memory leak.
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold menyediakan struktur dasar halaman (AppBar, Body, dll).
    return Scaffold(
      // Mengatur warna background menjadi gelap seperti tema Netflix.
      backgroundColor: Colors.black,
      body: Center(
        // Menggunakan SingleChildScrollView agar UI tidak error (overflow)
        // saat keyboard muncul di layar kecil.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Placeholder untuk foto profil.
              // TODO: Ganti CircleAvatar ini dengan foto profil yang Anda inginkan.
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey,
                backgroundImage: AssetImage('assets/images/ewakbalon.jpg'),
              ),
              const SizedBox(height: 40),

              // Judul atau salam pembuka.
              const Text(
                'Login Dulu Boy',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Username: Faqih || Password: 150',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // Form untuk menampung TextFormField.
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // TextFormField untuk username.
                    TextFormField(
                      controller: _usernameController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Username',
                        labelStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.grey[800],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      // Validasi input tidak boleh kosong.
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Username tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    // TextFormField untuk password.
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true, // Menyembunyikan teks password.
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.grey[800],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      // Validasi input tidak boleh kosong.
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Tombol Login.
              ElevatedButton(
                onPressed: _login, // Memanggil fungsi _login saat ditekan.
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.red, // Warna tombol merah khas Netflix.
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
