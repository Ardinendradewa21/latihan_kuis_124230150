// lib/pages/home_page.dart

import 'package:flutter/material.dart';
import '../models/movie_model.dart'; // Import model data film
import 'detail_page.dart'; // Import halaman detail untuk navigasi
import 'login_page.dart'; // Import halaman login untuk logout

// HomePage adalah StatelessWidget karena kontennya (daftar film) tidak berubah setelah dimuat.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold menyediakan kerangka visual utama untuk halaman.
    return Scaffold(
      backgroundColor:
          Colors.grey[900], // Background gelap agar senada dengan tema.
      appBar: AppBar(
        title: const Text(
          'Daftar Film',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black, // Warna AppBar.
        automaticallyImplyLeading:
            false, // Menghilangkan tombol kembali default.
        actions: [
          // Tombol untuk logout.
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              // Navigasi kembali ke LoginPage dan menghapus semua halaman sebelumnya dari stack.
              // Ini memastikan pengguna tidak bisa kembali ke HomePage setelah logout.
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (Route<dynamic> route) =>
                    false, // Predikat ini selalu false, menghapus semua route.
              );
            },
          ),
        ],
      ),
      // GridView.builder lebih efisien untuk daftar yang panjang karena hanya merender item yang terlihat di layar.
      body: GridView.builder(
        padding: const EdgeInsets.all(
          12.0,
        ), // Memberi sedikit ruang di sekitar grid.
        // gridDelegate mengatur layout dari grid.
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Menampilkan 2 item per baris.
          childAspectRatio: 0.65, // Rasio aspek item (lebar / tinggi).
          crossAxisSpacing: 12.0, // Jarak horizontal antar item.
          mainAxisSpacing: 12.0, // Jarak vertikal antar item.
        ),
        // itemCount adalah jumlah total item dalam daftar kita.
        itemCount: movieList.length,
        // itemBuilder adalah fungsi yang membangun setiap widget item di dalam grid.
        itemBuilder: (context, index) {
          // Mengambil satu objek film dari daftar berdasarkan index-nya.
          final MovieModel movie = movieList[index];
          // Menggunakan InkWell untuk membuat item bisa ditekan (tappable) dan memberikan efek ripple.
          return InkWell(
            onTap: () {
              // Aksi saat item ditekan: navigasi ke DetailPage.
              Navigator.push(
                context,
                MaterialPageRoute(
                  // Mengirim objek 'movie' yang dipilih ke DetailPage.
                  builder: (context) => DetailPage(movie: movie),
                ),
              );
            },
            child: Card(
              color: Colors.grey[850], // Warna latar belakang kartu.
              elevation: 4, // Memberi efek bayangan pada kartu.
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  10,
                ), // Memberi sudut melengkung.
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Widget untuk menampilkan poster film.
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10),
                      ),
                      child: Image.network(
                        movie.imgUrl,
                        width: double.infinity, // Mengisi lebar kartu.
                        fit: BoxFit
                            .cover, // Memastikan gambar menutupi area tanpa distorsi.
                        // Menampilkan loading indicator saat gambar sedang diunduh.
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                        // Menampilkan ikon error jika gambar gagal dimuat.
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.error, color: Colors.red),
                          );
                        },
                      ),
                    ),
                  ),
                  // Padding untuk memberi ruang pada teks di bawah gambar.
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Menampilkan judul film.
                        Text(
                          movie.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          maxLines: 1, // Membatasi judul hanya satu baris.
                          overflow: TextOverflow
                              .ellipsis, // Menampilkan '...' jika teks terlalu panjang.
                        ),
                        const SizedBox(height: 4),
                        // Menampilkan rating film.
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              movie.rating.toString(),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
