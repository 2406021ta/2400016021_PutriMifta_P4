import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// ── Model data resep dari API ──────────────────────────────
class ResepModel {
  final int id;
  final String nama;
  final String gambar;
  final double rating;
  final int waktuMasak; // dalam menit
  final String kesulitan;

  ResepModel({
    required this.id,
    required this.nama,
    required this.gambar,
    required this.rating,
    required this.waktuMasak,
    required this.kesulitan,
  });

  // Factory constructor: membuat objek dari JSON
  factory ResepModel.fromJson(Map<String, dynamic> json) {
    return ResepModel(
      id: json['id'] ?? 0,
      nama: json['name'] ?? 'Tanpa Nama',
      gambar: json['image'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      waktuMasak: json['cookTimeMinutes'] ?? 0,
      kesulitan: json['difficulty'] ?? 'Unknown',
    );
  }
}

// ── Fungsi fetch data dari API ─────────────────────────────
Future<List<ResepModel>> fetchResep() async {
  final response = await http.get(
    Uri.parse('https://dummyjson.com/recipes'),
  );

  if (response.statusCode == 200) {
    final Map<String, dynamic> jsonData = jsonDecode(response.body);
    final List<dynamic> recipes = jsonData['recipes'];
    // Map setiap JSON object menjadi objek ResepModel
    return recipes.map((item) => ResepModel.fromJson(item)).toList();
  } else {
    throw Exception('Gagal mengambil data. Status: ${response.statusCode}');
  }
}

// ── Widget Halaman API ─────────────────────────────────────
class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  // Menyimpan Future agar tidak dipanggil ulang saat rebuild
  late Future<List<ResepModel>> _futureResep;

  @override
  void initState() {
    super.initState();
    _futureResep = fetchResep();
  }

  // Fungsi refresh data
  void _refresh() {
    setState(() {
      _futureResep = fetchResep();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajahi Menu 🌍'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Tombol refresh
          IconButton(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),

      body: Column(
        children: [
          // ── Header info API ────────────────────────────────
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF5E6D3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFD4A96A)),
            ),
            child: Row(
              children: [
                const Icon(Icons.cloud_download_outlined,
                    color: Color(0xFF6F4E37), size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Data dari Internet (API)',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3E2723),
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'Sumber: dummyjson.com/recipes',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── FutureBuilder ──────────────────────────────────
          Expanded(
            child: FutureBuilder<List<ResepModel>>(
              future: _futureResep,
              builder: (context, snapshot) {
                // 1. LOADING: Data sedang diambil
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const _LoadingWidget();
                }

                // 2. ERROR: Terjadi kesalahan
                else if (snapshot.hasError) {
                  return _ErrorWidget(
                    pesan: snapshot.error.toString(),
                    onRetry: _refresh,
                  );
                }

                // 3. SUCCESS: Data berhasil diambil
                else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  final dataResep = snapshot.data!;
                  return _ListResep(dataResep: dataResep);
                }

                // 4. EMPTY: Data kosong
                else {
                  return const Center(
                    child: Text('Tidak ada data tersedia.'),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Loading ─────────────────────────────────────────
class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            color: Color(0xFF6F4E37),
            strokeWidth: 3,
          ),
          const SizedBox(height: 16),
          Text(
            'Mengambil data menu...',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Mohon tunggu sebentar',
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget Error ───────────────────────────────────────────
class _ErrorWidget extends StatelessWidget {
  final String pesan;
  final VoidCallback onRetry;

  const _ErrorWidget({required this.pesan, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.wifi_off_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            const Text(
              'Gagal Memuat Data',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3E2723),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Periksa koneksi internet Anda dan coba lagi.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Widget List Resep ──────────────────────────────────────
class _ListResep extends StatelessWidget {
  final List<ResepModel> dataResep;
  const _ListResep({required this.dataResep});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: dataResep.length,
      itemBuilder: (context, index) {
        final resep = dataResep[index];
        return _CardResep(resep: resep);
      },
    );
  }
}

// ── Widget Card Resep ──────────────────────────────────────
class _CardResep extends StatelessWidget {
  final ResepModel resep;
  const _CardResep({required this.resep});

  // Warna badge berdasarkan tingkat kesulitan
  Color _warnaBadge(String kesulitan) {
    switch (kesulitan.toLowerCase()) {
      case 'easy':
        return Colors.green;
      case 'medium':
        return Colors.orange;
      case 'hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Gambar resep
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              bottomLeft: Radius.circular(14),
            ),
            child: Image.network(
              resep.gambar,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
              loadingBuilder: (_, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: 90,
                  height: 90,
                  color: const Color(0xFFF5E6D3),
                  child: const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Color(0xFF6F4E37),
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                width: 90,
                height: 90,
                color: const Color(0xFFF5E6D3),
                child: const Icon(Icons.fastfood,
                    color: Color(0xFF6F4E37), size: 32),
              ),
            ),
          ),

          // Info resep
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama resep
                  Text(
                    resep.nama,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2723),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  // Rating bintang
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Color(0xFFFFB800), size: 16),
                      const SizedBox(width: 3),
                      Text(
                        resep.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6F4E37),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.access_time,
                          color: Colors.grey, size: 14),
                      const SizedBox(width: 3),
                      Text(
                        '${resep.waktuMasak} min',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // Badge kesulitan
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color:
                          _warnaBadge(resep.kesulitan).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      resep.kesulitan,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _warnaBadge(resep.kesulitan),
                      ),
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