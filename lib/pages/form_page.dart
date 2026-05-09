// ============================================================
// pages/form_page.dart
// Halaman Form Pemesanan
// Fungsi: Menerima input dari pengguna (nama, nomor meja,
//         pesanan) menggunakan Form + TextFormField dengan
//         validasi. Submit menampilkan SnackBar konfirmasi.
//
// Konsep yang digunakan:
//   - GlobalKey<FormState>
//   - TextEditingController
//   - TextFormField + validator
//   - ElevatedButton untuk submit
// ============================================================

import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  final String? namaMenu; // Opsional: prefill dari halaman detail

  const FormPage({super.key, this.namaMenu});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // GlobalKey untuk mengontrol state Form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk setiap field input
  final _namaController = TextEditingController();
  final _mejaController = TextEditingController();
  final _pesananController = TextEditingController();
  final _catatanController = TextEditingController();

  // State untuk loading saat submit
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Jika ada nama menu dari halaman detail, prefill otomatis
    if (widget.namaMenu != null) {
      _pesananController.text = widget.namaMenu!;
    }
  }

  @override
  void dispose() {
    // Selalu dispose controller untuk menghindari memory leak
    _namaController.dispose();
    _mejaController.dispose();
    _pesananController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  // Fungsi submit form
  void _submitForm() async {
    // Validasi semua field
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulasi proses pengiriman (delay 1.5 detik)
      await Future.delayed(const Duration(milliseconds: 1500));

      setState(() => _isLoading = false);

      // Tampilkan SnackBar sukses
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Pesanan ${_namaController.text} berhasil dibuat! 🎉',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.green.shade600,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );

        // Reset form setelah berhasil submit
        _formKey.currentState!.reset();
        _namaController.clear();
        _mejaController.clear();
        _pesananController.clear();
        _catatanController.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pemesanan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header form ──────────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5E6D3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6F4E37),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.receipt_long,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Buat Pesanan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3E2723),
                          ),
                        ),
                        Text(
                          'Isi formulir berikut untuk memesan',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6F4E37),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Form ─────────────────────────────────────────
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Field: Nama Pelanggan ──────────────────
                  const _LabelField(label: 'Nama Pelanggan', required: true),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _namaController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      hintText: 'Contoh: Ahmad Fauzi',
                      prefixIcon: Icon(Icons.person_outline,
                          color: Color(0xFF6F4E37)),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama pelanggan tidak boleh kosong';
                      }
                      if (value.trim().length < 3) {
                        return 'Nama minimal 3 karakter';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Field: Nomor Meja ──────────────────────
                  const _LabelField(label: 'Nomor Meja', required: true),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _mejaController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Contoh: 5',
                      prefixIcon: Icon(Icons.table_restaurant_outlined,
                          color: Color(0xFF6F4E37)),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nomor meja tidak boleh kosong';
                      }
                      final angka = int.tryParse(value.trim());
                      if (angka == null || angka < 1 || angka > 50) {
                        return 'Nomor meja harus angka 1–50';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Field: Pesanan ─────────────────────────
                  const _LabelField(label: 'Pesanan', required: true),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _pesananController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'Contoh: Cappuccino, Burger Special',
                      prefixIcon: Icon(Icons.restaurant_menu_outlined,
                          color: Color(0xFF6F4E37)),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Pesanan tidak boleh kosong';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Field: Catatan (Opsional) ──────────────
                  const _LabelField(label: 'Catatan Tambahan', required: false),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _catatanController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText:
                          'Contoh: Tanpa bawang, tidak pedas, dll. (opsional)',
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(bottom: 40),
                        child: Icon(Icons.notes_outlined,
                            color: Color(0xFF6F4E37)),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      alignLabelWithHint: true,
                    ),
                    // Tidak ada validasi karena opsional
                  ),

                  const SizedBox(height: 28),

                  // ── Tombol Submit ──────────────────────────
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitForm,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                          : const Text(
                              'Kirim Pesanan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ── Tombol Kembali ─────────────────────────
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_outlined),
                      label: const Text('Kembali'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Info bawah ───────────────────────────────────
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline,
                      color: Colors.blue.shade600, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Pesanan akan diproses dalam 15–20 menit.',
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontSize: 12,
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
}

// ── Widget Label Field ─────────────────────────────────────
class _LabelField extends StatelessWidget {
  final String label;
  final bool required;
  const _LabelField({required this.label, required this.required});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF3E2723),
            fontSize: 14,
          ),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}