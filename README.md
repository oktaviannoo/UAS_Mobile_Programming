# CineCatalog - Katalog Film (UAS Mobile Programming)

Aplikasi mobile Flutter yang menampilkan katalog film dinamis dari **TMDB (The Movie Database) API** dengan tampilan **Dark Cinema Theme**, filter kategori genre, pencarian film, halaman detail lengkap, halaman **Watchlist Saya**, serta fitur notifikasi lokal pengingat menonton (*Watchlist Reminder*).

Dibuat dan dikembangkan sebagai proyek **Ujian Akhir Semester (UAS)** mata kuliah Pemrograman Mobile (lanjutan dari proyek UTS).

## Fitur Utama

- **Katalog Film Populer (*Dark Cinema Theme*):** Menampilkan daftar film populer dari TMDB API dalam tata letak **Grid Poster 2 Kolom** dengan tema gelap (`#121212`), aksen merah (`#E50914`), gradasi kartu, serta *badge* rating bintang emas.
- **Filter Film Berdasarkan Genre Dinamis:** Menyediakan `ChoiceChip` horizontal (*Semua, Action, Comedy, Drama, Horror, Romance, Sci-Fi, Animation*) yang memuat daftar film sesuai kategori melalui endpoint `/discover/movie`.
- **Pencarian Film (*Search Bar*):** Kolom pencarian interaktif untuk mencari judul film tertentu secara dinamis ke endpoint `/search/movie`, dilengkapi tombol hapus (`X`) untuk mengembalikan daftar film ke kondisi awal.
- **Halaman Detail Film (`MovieDetailPage`):** Menampilkan informasi lengkap saat poster diketuk, mencakup gambar latar lebar (*backdrop*), poster film, judul, tanggal rilis, rating, label (*chip*) genre, dan sinopsis lengkap.
- **Halaman Watchlist Saya (`WatchlistPage`):** Halaman baru yang dapat diakses melalui ikon *bookmark* merah di bagian kanan atas `AppBar` `HomePage`. Menampilkan daftar film yang telah ditandai pengguna, lengkap dengan tombol hapus untuk mengeluarkan film dari daftar dan navigasi langsung kembali ke halaman detail film.
- **Notifikasi Lokal Pengingat Menonton (*Watchlist Reminder*):** Tombol **"Ingatkan Saya untuk Menonton"** di halaman detail yang otomatis menyimpan film ke daftar **Watchlist Saya**, memicu notifikasi langsung ke bilah status perangkat Android menggunakan `flutter_local_notifications`, serta menampilkan konfirmasi `SnackBar`.
- **Penanganan Kondisi Data (*Loading, Empty, & Error State*):** Menampilkan indikator `CircularProgressIndicator` saat memuat data, pesan *"Film tidak ditemukan."* jika hasil pencarian kosong, serta ikon dan pesan galat saat jaringan terputus.
- **Tombol Muat Ulang (*Coba Lagi*):** Memungkinkan pengguna mencoba mengambil ulang data dari server ketika terjadi kegagalan koneksi tanpa harus menutup aplikasi.
- **Gambar Pengganti (*Placeholder* & *Error Builder*):** Menampilkan gambar pengganti otomatis apabila data film dari API tidak memiliki poster atau *backdrop*, sehingga tampilan grid tetap rapi.

## Pengembangan dari UTS ke UAS

- **Halaman Baru (`WatchlistPage`) & Integrasi Navigasi:** Menambahkan halaman baru **Watchlist Saya** (`lib/pages/watchlist_page.dart`) beserta `WatchlistService` untuk mengelola daftar film pilihan, terhubung melalui navigasi `Navigator.push` dari ikon *bookmark* di `AppBar` `HomePage` dan tombol pengingat di `MovieDetailPage`.
- **Pembaruan UI/UX:** Mengubah tema terang (*Light Theme*) dan daftar memanjang (`ListView`) pada UTS menjadi **Dark Cinema Theme** dengan tata letak **Grid 2 Kolom** (`GridView`).
- **Filter Dinamis:** Menambahkan filter kategori berbasis genre menggunakan `ChoiceChip` dan endpoint `/discover/movie`.
- **Halaman Detail Lebih Informatif:** Menambahkan *backdrop image* bergradasi, label kategori genre, dan tombol pengingat tontonan.
- **Integrasi Notifikasi Lokal:** Menambahkan layanan `NotificationService` dengan `flutter_local_notifications` dan *Core Library Desugaring* pada konfigurasi Gradle Android.

## Teknologi dan Package

- **Flutter & Dart**
- **`http`** (`^1.2.0`) — Permintaan HTTP GET asinkron ke TMDB API.
- **`flutter_local_notifications`** (`^17.2.2`) — Menampilkan notifikasi lokal pengingat menonton pada perangkat Android.
- **TMDB API (v3)** — Sumber data film populer, pencarian, dan filter genre.

## Struktur Folder

```text
lib/
├── main.dart
├── models/
│   ├── movie.dart
│   └── genre.dart
├── services/
│   ├── api_service.dart
│   └── notification_service.dart
└── pages/
    ├── home_page.dart
    ├── movie_detail_page.dart
    └── watchlist_page.dart
```
## Langkah Menjalankan Aplikasi

1. Pastikan Flutter SDK sudah terpasang.
2. Clone repositori ini, lalu masuk ke foldernya.
3. Jalankan `flutter pub get`.
4. Daftar di themoviedb.org, lalu ambil API Key (v3 auth) di Settings > API.
5. Buka `lib/services/api_service.dart` dan isi API key pada baris:

   `static const String _apiKey = 'ISI_API_KEY_ANDA';`

6. Jalankan dengan `flutter run`. Disarankan memakai emulator atau perangkat fisik Android agar fitur notifikasi lokal berjalan optimal serta menghindari pemblokiran gambar poster (CORS) pada mode web.

## Atribusi

Aplikasi ini menggunakan data dari TMDB API, tetapi tidak didukung atau disertifikasi oleh TMDB.

## Pembuat

- Nama: Nur Zidan Ramadhani Oktaviano Putra
- NIM: 240605110025
- Kelas: Mobile Programming C/Mobile Programming Praktikum H
