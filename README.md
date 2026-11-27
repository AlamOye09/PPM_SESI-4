# NusaBookstore - Aplikasi Toko Buku Sederhana (Flutter + Provider)

Tugas Mata Kuliah Pemrograman Perangkat Bergerak (Sesi 4 - Navigasi, Routing, dan State Management menggunakan Provider).

- **Nama:** Muhammad Noer Alamsyah
- **NIM:** 20240040027
- **Kelas:** TI24C — Universitas Nusa Putra

## Fitur Utama
- **Manajemen State dengan Provider (`MultiProvider`)**: Mengelola state keranjang belanja (`CartProvider`) dan tema aplikasi (`ThemeProvider`).
- **Katalog Buku**: Menampilkan daftar buku lengkap dengan tombol tambah ke keranjang serta indikator *badge* jumlah item secara *real-time* di `AppBar`.
- **Keranjang Belanja**: Mengatur kuantitas item (`+` dan `-`), menghitung total item dan total harga otomatis dalam format Rupiah, serta fitur *Checkout* dengan notifikasi `SnackBar`.
- **Light & Dark Mode**: Perubahan tema dinamis yang langsung diterapkan ke seluruh halaman aplikasi.

## Struktur Folder
```text
lib/
├── models/
│   └── book.dart
├── providers/
│   ├── cart_provider.dart
│   └── theme_provider.dart
├── screens/
│   ├── catalog_screen.dart
│   └── cart_screen.dart
└── main.dart

```

## Screenshot Aplikasi

### 1. Halaman Katalog (Light Mode & Badge Keranjang)
![Halaman Katalog Light Mode](screenshots/katalog_light.png)

### 2. Halaman Katalog (Dark Mode)
![Halaman Katalog Dark Mode](screenshots/katalog_dark.png)

### 3. Halaman Keranjang & Total Harga
![Halaman Keranjang](screenshots/keranjang.png)

### 4. Notifikasi SnackBar Setelah Checkout
![Checkout SnackBar](screenshots/checkout.png)