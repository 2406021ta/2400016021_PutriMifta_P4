# ☕ CafeKu — Aplikasi Flutter

Aplikasi Flutter bertema cafe/restoran yang dibuat untuk memenuhi tugas **Praktikum 4**:  
Navigasi, Input Pengguna & API Consumption.

---

## 📁 Struktur File

```
RESTORAN_MIFTA/
├── lib/
│   ├── main.dart              # Entry point + konfigurasi tema
│   └── pages/
│       ├── home_page.dart     # Halaman utama + daftar menu
│       ├── detail_page.dart   # Detail menu yang dipilih
│       ├── form_page.dart     # Form pemesanan dengan validasi
│       └── api_page.dart      # Data menu dari internet (API)
├── pubspec.yaml               # Konfigurasi project + dependency
└── README.md                  # Panduan ini
```

---

## 📄 Penjelasan Setiap File

| File | Fungsi |
|------|--------|
| `main.dart` | Menjalankan aplikasi, mengatur tema warna (coklat/cream) |
| `home_page.dart` | Menampilkan banner, daftar menu dengan GestureDetector, tombol navigasi |
| `detail_page.dart` | Detail gambar, harga, dan deskripsi menu yang dipilih |
| `form_page.dart` | Form pemesanan dengan TextFormField, validasi, dan GlobalKey |
| `api_page.dart` | Fetch data API dengan http, tampilkan dengan FutureBuilder & ListView |

---

## 🧩 Konsep Flutter yang Diimplementasikan

| Konsep | File | Keterangan |
|--------|------|------------|
| Navigator.push | home_page.dart | Berpindah ke detail, form, API |
| Navigator.pop | detail_page.dart, form_page.dart | Kembali ke halaman sebelumnya |
| GestureDetector | home_page.dart | onTap → detail, onLongPress → favorit |
| Form + GlobalKey | form_page.dart | Mengelola state validasi form |
| TextFormField + validator | form_page.dart | Input dengan validasi |
| TextEditingController | form_page.dart | Mengambil nilai input |
| ElevatedButton | home_page.dart, form_page.dart | Aksi utama |
| OutlinedButton | home_page.dart, detail_page.dart | Aksi sekunder |
| http package | api_page.dart | Mengambil data dari internet |
| async/await | api_page.dart | Pemrograman asinkron |
| FutureBuilder | api_page.dart | Menangani loading/error/success |
| ListView.builder | api_page.dart | Menampilkan daftar data dari API |
| SnackBar | home_page.dart, form_page.dart | Notifikasi interaktif |

---

## 📦 Package yang Harus Diinstall

Hanya satu package tambahan:

```yaml
dependencies:
  http: ^0.13.6
```

---

## 🚀 Cara Menjalankan Project

### 1. Pastikan Flutter sudah terinstall
```bash
flutter --version
```

### 2. Clone / copy file ke folder project
Salin semua file ke folder `RESTORAN_MIFTA/` yang sudah ada.

### 3. Install dependency
```bash
cd RESTORAN_MIFTA
flutter pub get
```

### 4. Jalankan aplikasi
```bash
flutter run
```

> Jika ada beberapa device, pilih emulator atau perangkat fisik yang diinginkan.

### 5. Build APK (opsional)
```bash
flutter build apk --release
```

---

## 🎨 Tema Warna

| Warna | Kode Hex | Penggunaan |
|-------|----------|------------|
| Coklat Kopi | `#6F4E37` | AppBar, tombol utama, teks judul |
| Caramel | `#D4A96A` | Aksen, border, badge |
| Cream | `#FDF6EC` | Background halaman |
| Coklat Muda | `#F5E6D3` | Card background, container info |
| Coklat Tua | `#3E2723` | Teks nama menu |

---

## 📡 API yang Digunakan

- **URL**: `https://dummyjson.com/recipes`
- **Method**: GET
- **Response**: JSON berisi list resep/menu
- **Field yang dipakai**: `name`, `image`, `rating`, `cookTimeMinutes`, `difficulty`

---

## ⚠️ Catatan

- Pastikan perangkat/emulator **terhubung ke internet** agar halaman API dan gambar menu bisa dimuat.
- Gambar menu menggunakan `Image.network` dari Unsplash (memerlukan internet).
- Aplikasi sudah menangani kondisi loading dan error pada halaman API.