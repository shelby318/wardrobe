# Wardrobe

Mall pajangan pakaian 3D. Semua orang bisa membuat toko pajangan berisi
produk pakaian dan harga. Website ini **bukan tempat transaksi**: pembelian
diarahkan ke kontak WhatsApp atau tautan toko daring masing-masing toko.

## Fitur versi pertama

- Halaman utama seperti mall terang: setiap toko tampil sebagai etalase
  premium berbahan batu terang, kaca melengkung, aksen kuningan, cahaya
  hangat, dan contoh pakaian di atas alas pajangan, tanpa tulisan nama toko.
- Masuk toko: ruangan terang, pakaian melayang digeser sebagai slide 3D
  melingkar (bukan digantung, bukan kartu biasa).
- Harga, tombol hubungi toko (WhatsApp), dan tombol tautan toko daring.
- Buat toko + akun pemilik (Supabase Auth) + tambah produk + unggah foto
  produk ke bucket `product-photos`; toko terlihat semua pengunjung.
- Tanpa cermin/kamera: fokus etalase mall 3D dan slide pakaian 3D.

## Supabase

Proyek Supabase **Wardrobe** (ref `ftisuhnlxiitvrgtnpgd`, region Singapura).
`schema.sql` sudah dijalankan (tabel `stores`/`products`, RLS: baca publik,
tulis hanya pemilik, bucket foto `product-photos`), dan publishable key
sudah terisi di `config.js`. Website memakai Supabase Auth (daftar/masuk
email+kata sandi) dan REST langsung dari browser, tanpa SDK.

Bila tabel masih kosong atau database belum terjangkau, halaman utama
menampilkan satu toko contoh (Luma Fashion) sebagai cadangan. Begitu ada toko sungguhan
di database, yang tampil hanya toko sungguhan itu.

## Foto produk contoh

Toko contoh **Luma Fashion** memakai foto pakaian asli (bukan
ilustrasi) di `assets/`: etalase dan slide 3D memakai versi latar
transparan `assets/<nama>-cut.webp` agar pakaian tampil bersih. Sumber foto
(halaman produk asal, diakses 8 Des 2026):

- `kemeja-biru` — https://www.davidjones.com/product/swims-amalfi-long-sleeve-italian-linen-shirt-27106639?nav=962905
- `gaun-pink` — https://www.shein.se/Balabala-Girls'-Jacket,-Children's-Spring/Young-Girls-Clothing-c-2058.html
- `kulot-krem` — https://www.glami.lv/about-you/about-you-klasiskas-bikses-sanja-bess-4973587/
- `jaket-denim` — https://www.preen.com.ar/shop/
- `kemeja-batik` — https://batikartora.com/ (foto produk kemeja batik)
- `tunik-sage` — https://www.walmart.com/ (foto produk tunik sage)
- `kaos-ungu` — https://www.viptrois.com/mens-oversized-cotton-tshirt-unisex-breathable-relaxed-fit/dp/33231067
- `cargo-hitam` — https://www.senser.net/products/senserads-aad713d1-fca2-4f72-8cdf-76c8a2af5980/196/carhartt-wip-logo-patch-cargo-trousers-409276782911488
