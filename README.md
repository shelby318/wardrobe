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
- Buat toko + akun pemilik + tambah produk + upload foto produk
  (tersimpan lokal di perangkat pada versi pertama).
- Cermin kamar ganti: kamera real time (bukan foto), pakaian digambar
  mengikuti pose bahu/pinggul dengan MediaPipe Pose Landmarker bila
  perangkat mendukung; ada pengatur ukuran/posisi manual sebagai cadangan.
  Ini overlay pakaian mengikuti pose, bukan kain 3D fisik yang benar-benar
  membungkus badan.

## Supabase

Proyek Supabase **Wardrobe** (ref `ftisuhnlxiitvrgtnpgd`, region Singapura)
sudah dibuat. Untuk mengaktifkan database bersama:

1. Buka Supabase Dashboard > SQL Editor, jalankan `schema.sql`
   (tabel `stores`/`products`, RLS: baca publik, tulis hanya pemilik,
   bucket foto `product-photos`).
2. Ambil anon/publishable key di Project Settings > API Keys.
3. Isi `anonKey` di `config.js`, lalu hubungkan form buat toko ke
   Supabase Auth + REST.

Sampai langkah itu selesai, toko buatan pengguna tersimpan lokal di
browser perangkat masing-masing dan belum terlihat oleh pengunjung lain.
