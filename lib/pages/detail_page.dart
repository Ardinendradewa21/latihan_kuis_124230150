// lib/pages/detail_page.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Import package untuk membuka URL.
import '../models/movie_model.dart'; // Import model data film.

// DetailPage adalah StatelessWidget karena hanya menampilkan data yang diterima.
class DetailPage extends StatelessWidget {
  // Properti untuk menampung objek film yang dikirim dari HomePage.
  final MovieModel movie;

  // Constructor yang mewajibkan adanya objek movie saat halaman ini dibuat.
  const DetailPage({super.key, required this.movie});

  // Fungsi async untuk meluncurkan URL.
  Future<void> _launchURL(String url) async {
    // Mengonversi String URL menjadi objek Uri.
    final Uri uri = Uri.parse(url);
    // Memeriksa apakah perangkat bisa membuka Uri tersebut.
    if (!await launchUrl(uri)) {
      // Jika tidak bisa, lempar sebuah exception.
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Background gelap.
      // AppBar yang judulnya dinamis sesuai judul film.
      appBar: AppBar(
        title: Text(movie.title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[900],
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), // Warna tombol kembali.
      ),
      // SingleChildScrollView memungkinkan konten di-scroll jika tidak muat di layar.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan poster film di bagian atas.
            Image.network(
              movie.imgUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            // Padding untuk memberi jarak antara konten dengan tepi layar.
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Menampilkan judul dan tahun rilis.
                  Text(
                    '${movie.title} (${movie.year})',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Menampilkan rating film dengan ikon bintang.
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 5),
                      Text(
                        'Rating: ${movie.rating}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Bagian Sinopsis.
                  _buildSectionTitle('Sinopsis'),
                  Text(
                    movie.synopsis,
                    style: const TextStyle(color: Colors.white70, height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  // Menampilkan informasi tambahan seperti Genre dan Sutradara.
                  _buildInfoRow('Genre', movie.genre),
                  _buildInfoRow('Sutradara', movie.director),
                  const SizedBox(height: 20),

                  // Bagian Daftar Pemeran.
                  _buildSectionTitle('Pemeran'),
                  // Menggunakan Wrap agar Chip bisa pindah ke baris baru jika tidak muat.
                  Wrap(
                    spacing: 8.0, // Jarak horizontal antar chip.
                    runSpacing: 4.0, // Jarak vertikal antar baris chip.
                    children: movie.casts
                        .map(
                          (cast) => Chip(
                            label: Text(cast),
                            backgroundColor: Colors.grey[800],
                            labelStyle: const TextStyle(color: Colors.white),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 30),

                  // Tombol untuk membuka link eksternal (Fitur Bonus).
                  Center(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.link, color: Colors.black),
                      label: const Text(
                        'Buka di Wikipedia',
                        style: TextStyle(color: Colors.black),
                      ),
                      onPressed: () {
                        // Memanggil fungsi untuk membuka URL saat tombol ditekan.
                        _launchURL(movie.movieUrl);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk membuat judul setiap bagian agar kode tidak berulang.
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Widget helper untuk membuat baris informasi (misal: Genre: Sci-Fi).
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Expanded memastikan teks 'value' akan mengisi sisa ruang
          // dan pindah ke baris baru jika terlalu panjang.
          Expanded(
            child: Text(value, style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
