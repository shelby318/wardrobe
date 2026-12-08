# Wardrobe

Mal pajangan pakaian 3D. Semua orang bisa membuat toko pajangan berisi
produk pakaian dan harga. Website ini **bukan tempat transaksi**: pembelian
diarahkan ke kontak WhatsApp atau link olshop masing-masing toko.

## Fitur versi pertama

- Halaman utama seperti mal terang: setiap toko tampil sebagai etalase
  visual dengan papan nama, tenda, dan contoh pakaian di jendela.
- Masuk toko: ruangan terang, pakaian melayang digeser sebagai slide 3D
  melingkar (bukan digantung, bukan kartu biasa).
- Harga, tombol hubungi toko (WhatsApp), dan tombol link olshop.
- Buat toko + akun pemilik (Supabase Auth) + tambah produk + upload foto
  produk ke bucket `product-photos`; toko terlihat semua pengunjung.
- Cermin kamar ganti: kamera real time (bukan foto), pakaian digambar
  mengikuti pose bahu/pinggul dengan MediaPipe Pose Landmarker bila
  perangkat mendukung; ada pengatur ukuran/posisi manual sebagai cadangan.
  Ini overlay pakaian mengikuti pose, bukan kain 3D fisik yang benar-benar
  membungkus badan.

## Supabase

Proyek Supabase **Wardrobe** (ref `ftisuhnlxiitvrgtnpgd`, region Singapura).
`schema.sql` sudah dijalankan (tabel `stores`/`products`, RLS: baca publik,
tulis hanya pemilik, bucket foto `product-photos`), dan publishable key
sudah terisi di `config.js`. Website memakai Supabase Auth (daftar/masuk
email+kata sandi) dan REST langsung dari browser, tanpa SDK.

Bila tabel masih kosong atau database belum terjangkau, halaman utama
menampilkan toko contoh fiktif sebagai cadangan. Begitu ada toko sungguhan
di database, yang tampil hanya toko sungguhan itu.
