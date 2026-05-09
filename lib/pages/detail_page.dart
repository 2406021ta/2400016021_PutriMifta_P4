// ============================================================
// pages/detail_page.dart
// Halaman Detail Menu
// Fungsi: Menampilkan gambar besar, nama, harga, dan deskripsi
//         menu yang dipilih dari halaman Home.
//         Tombol kembali menggunakan Navigator.pop().
// ============================================================

import 'package:flutter/material.dart';
import 'home_page.dart'; // Import untuk mengakses class MenuItem
import 'form_page.dart'; // Untuk tombol langsung pesan

class DetailPage extends StatelessWidget {
  final MenuItem menu;
  const DetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar transparan agar gambar terlihat full
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Tombol kembali menggunakan Navigator.pop
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              color: Color(0xFF6F4E37),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          // ── Gambar Menu (Hero Image) ─────────────────────
          Stack(
            children: [
              Image.network(
                menu.gambar,
                width: double.infinity,
                height: 280,
                fit: BoxFit.cover,
                loadingBuilder: (_, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: double.infinity,
                    height: 280,
                    color: const Color(0xFFF5E6D3),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                  );
                },
                errorBuilder: (_, __, ___) => Container(
                  width: double.infinity,
                  height: 280,
                  color: const Color(0xFFF5E6D3),
                  child: const Icon(Icons.restaurant,
                      size: 80, color: Color(0xFF6F4E37)),
                ),
              ),
              // Gradient overlay bawah gambar
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 80,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Color(0xFFFDF6EC), Colors.transparent],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ── Konten Detail ────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge kategori
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5E6D3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      menu.kategori,
                      style: const TextStyle(
                        color: Color(0xFF6F4E37),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Nama menu
                  Text(
                    menu.nama,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2723),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Harga
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6F4E37),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          menu.harga,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Indikator ketersediaan
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            'Tersedia',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Garis pemisah
                  const Divider(color: Color(0xFFE8D5B7)),

                  const SizedBox(height: 16),

                  // Label deskripsi
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6F4E37),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Teks deskripsi
                  Text(
                    menu.deskripsi,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF5D4037),
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Informasi tambahan
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5E6D3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _InfoItem(
                          icon: Icons.access_time,
                          label: '15–20 min',
                          sublabel: 'Waktu Saji',
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: const Color(0xFFD4A96A),
                        ),
                        _InfoItem(
                          icon: Icons.star,
                          label: '4.8 ★',
                          sublabel: 'Rating',
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: const Color(0xFFD4A96A),
                        ),
                        _InfoItem(
                          icon: Icons.local_fire_department,
                          label: 'Hot',
                          sublabel: 'Populer',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Tombol Pesan Sekarang
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FormPage(namaMenu: menu.nama),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart_outlined),
                      label: const Text(
                        'Pesan Sekarang',
                        style: TextStyle(fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Tombol Kembali
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_outlined),
                      label: const Text('Kembali ke Menu'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Info Item kecil ─────────────────────────────────
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sublabel;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.sublabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF6F4E37), size: 22),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF3E2723),
            fontSize: 13,
          ),
        ),
        Text(
          sublabel,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}