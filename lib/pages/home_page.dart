import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'form_page.dart';
import 'api_page.dart';

// ── Model data menu lokal ──────────────────────────────────
class MenuItem {
  final String nama;
  final String harga;
  final String gambar; // URL gambar online
  final String deskripsi;
  final String kategori; // "Makanan" atau "Minuman"

  const MenuItem({
    required this.nama,
    required this.harga,
    required this.gambar,
    required this.deskripsi,
    required this.kategori,
  });
}

// ── Data menu cafe ─────────────────────────────────────────
const List<MenuItem> daftarMenu = [
  MenuItem(
    nama: 'Cappuccino',
    harga: 'Rp 28.000',
    gambar:
        'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=400&q=80',
    deskripsi:
        'Cappuccino klasik dengan espresso double shot, susu steamed berbusa tebal, dan taburan bubuk coklat. Sempurna untuk pagi hari.',
    kategori: 'Minuman',
  ),
  MenuItem(
    nama: 'Burger Special',
    harga: 'Rp 45.000',
    gambar:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=80',
    deskripsi:
        'Burger daging sapi premium dengan saus spesial, selada segar, tomat, keju cheddar leleh, dan acar. Disajikan dengan kentang goreng.',
    kategori: 'Makanan',
  ),
  MenuItem(
    nama: 'Pizza Margherita',
    harga: 'Rp 65.000',
    gambar:
        'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=400&q=80',
    deskripsi:
        'Pizza tipis dengan saus tomat segar, keju mozzarella premium, daun basil, dan minyak zaitun. Dipanggang di oven kayu.',
    kategori: 'Makanan',
  ),
  MenuItem(
    nama: 'Mie Ayam',
    harga: 'Rp 22.000',
    gambar:
        'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400&q=80',
    deskripsi:
        'Mie ayam lezat dengan ayam cincang berbumbu, pangsit goreng renyah, daun bawang, dan kuah kaldu gurih. Favorit pelanggan!',
    kategori: 'Makanan',
  ),
  MenuItem(
    nama: 'Matcha Latte',
    harga: 'Rp 32.000',
    gambar:
        'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=400&q=80',
    deskripsi:
        'Matcha premium dari Jepang dengan susu oat segar, sedikit madu, dan foam susu lembut. Rasa manis alami yang menenangkan.',
    kategori: 'Minuman',
  ),
];

// ── Widget Halaman Home ────────────────────────────────────
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CafeKu ☕'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Selamat datang di CafeKu! 🎉'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(0),
        children: [
          // ── Banner Cafe ──────────────────────────────────
          _BannerCafe(),

          // ── Tombol Navigasi Utama ────────────────────────
          _TombolNavigasi(context: context),

          // ── Judul Daftar Menu ────────────────────────────
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              '🍽️ Menu Pilihan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6F4E37),
              ),
            ),
          ),

          // ── Daftar Card Menu ─────────────────────────────
          ...daftarMenu.map(
            (menu) => _CardMenu(menu: menu),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ── Widget Banner Cafe ─────────────────────────────────────
class _BannerCafe extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF6F4E37), Color(0xFFD4A96A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6F4E37).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Dekorasi lingkaran
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            right: 30,
            bottom: -30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),

          // Konten banner
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Selamat Datang di',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'CafeKu ☕',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Nikmati cita rasa terbaik\ndari dapur kami untuk Anda',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '🕐 Buka: 08.00 – 22.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Tombol Navigasi ─────────────────────────────────
class _TombolNavigasi extends StatelessWidget {
  final BuildContext context;
  const _TombolNavigasi({required this.context});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // ElevatedButton → Form Pemesanan
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FormPage()),
                );
              },
              icon: const Icon(Icons.receipt_long, size: 18),
              label: const Text('Pesan Sekarang'),
            ),
          ),
          const SizedBox(width: 12),
          // OutlinedButton → Halaman API
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ApiPage()),
                );
              },
              icon: const Icon(Icons.explore_outlined, size: 18),
              label: const Text('Jelajahi Menu'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Card Menu ───────────────────────────────────────
class _CardMenu extends StatelessWidget {
  final MenuItem menu;
  const _CardMenu({required this.menu});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Tap → pindah ke halaman detail
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(menu: menu),
          ),
        );
      },
      // Long press → tampilkan SnackBar favorit
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❤️ ${menu.nama} ditambahkan ke favorit!'),
            backgroundColor: const Color(0xFF6F4E37),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Gambar menu
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
              child: Image.network(
                menu.gambar,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                loadingBuilder: (_, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 100,
                    height: 100,
                    color: const Color(0xFFF5E6D3),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF6F4E37),
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
                errorBuilder: (_, __, ___) => Container(
                  width: 100,
                  height: 100,
                  color: const Color(0xFFF5E6D3),
                  child: const Icon(Icons.restaurant,
                      color: Color(0xFF6F4E37), size: 36),
                ),
              ),
            ),

            // Info menu
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Badge kategori
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5E6D3),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        menu.kategori,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF6F4E37),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      menu.nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3E2723),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      menu.deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      menu.harga,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Ikon panah
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Color(0xFFD4A96A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}