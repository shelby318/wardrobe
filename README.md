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
- Buat toko + tambah produk + unggah foto produk ke bucket
  `product-photos`; toko terlihat semua pengunjung. Tidak ada login
  email/kata sandi: login cukup sekali dengan akun Telegram.
- Tanpa cermin/kamera: fokus etalase mall 3D dan slide pakaian 3D.
- Telegram Mini App: script resmi `telegram-web-app.js` dimuat, halaman
  memanggil `ready()`/`expand()`, dan nama pengguna Telegram tampil di
  tombol header bila dibuka dari Telegram. Di web biasa tombol
  **Masuk dengan Telegram** membuka bot Wardrobe.

## Telegram Mini App

Username bot yang diusulkan: **@wardrobe_mall_bot**
(`https://t.me/wardrobe_mall_bot`). Bila username itu tidak tersedia saat
bot dibuat, ganti konstanta `TELEGRAM_BOT_USERNAME` di `index.html` dengan
username bot yang sebenarnya, lalu unggah ulang.

Pengaturan bot yang perlu dilakukan pemilik akun Telegram:

1. Buat bot lewat BotFather dengan username di atas (atau username lain
   yang tersedia).
2. Atur Mini App / tombol menu bot ke
   `https://shelby318.github.io/wardrobe/?v=20261209-2`. Akhiran `?v=…`
   adalah penangkal cache: naikkan angkanya setiap kali `index.html`
   berubah, karena webview Telegram dan GitHub Pages (cache 10 menit)
   bisa menampilkan versi lama yang masih meminta masuk lagi.
3. Buka bot, ketuk tombol menu, dan pastikan nama pengguna Telegram tampil
   di header Wardrobe. Membuka tautan situs langsung dari chat membuka
   peramban dalam Telegram (bukan Mini App), jadi data akun tidak terbaca
   dan tombol **Masuk dengan Telegram** tetap tampil — itu normal.

Login hanya dengan Telegram: dibuka dari tombol menu bot, pengguna
otomatis masuk sekali dari akun Telegramnya dan namanya tampil di header
tanpa tombol masuk. Deteksi membaca `initDataUnsafe` sekaligus data
peluncuran `tgWebAppData` di hash URL sebagai cadangan, dan memeriksa
ulang beberapa kali setelah halaman tampil, jadi status login tetap
terbaca walau skrip Telegram lambat/gagal dimuat. Di web biasa tombol
**Masuk dengan Telegram** membuka bot. Membuat toko dan
menambah produk memakai ID akun Telegram (`stores.telegram_id`) sebagai
identitas pemilik — tanpa email dan tanpa kata sandi.

Privasi dan keamanan (jujur): nama pengguna hanya ditampilkan selama
halaman terbuka dan tidak disimpan; yang disimpan hanya ID Telegram
pemilik toko. Namun `initDataUnsafe` belum diverifikasi server dengan
token bot (HMAC), jadi identitas Telegram ini belum bukti kuat: orang
yang tahu ID Telegram pemilik secara teknis bisa memalsukan penulisan
lewat API selama kebijakan RLS anonim di `schema.sql` dipakai. Ini
kompromi sementara sesuai permintaan login Telegram saja. Sebelum
dianggap aman penuh, `initData` wajib diverifikasi di server (mis.
Supabase Edge Function dengan token bot) dan kebijakan anonim itu
dicabut. Token bot tidak pernah ditampilkan/disimpan di website.

## Supabase

Proyek Supabase **Wardrobe** (ref `ftisuhnlxiitvrgtnpgd`, region Singapura).
Publishable key sudah terisi di `config.js`. Website memakai REST
langsung dari browser, tanpa SDK dan tanpa login email. Bagian
"Login Telegram saja" di akhir `schema.sql` (kolom `telegram_id` +
kebijakan penulisan Telegram) **perlu dijalankan sekali** di Supabase
Dashboard > SQL Editor agar buat toko/tambah produk dari Telegram
berhasil; sebelum itu database lama menolak toko baru. Bila muncul
`permission denied for table stores`, jalankan juga
`fix-telegram-grants.sql`: policy RLS saja tidak cukup, role
`anon`/`authenticated` juga wajib punya privilege tabel. Perbaikan itu
hanya memberi `anon` SELECT + INSERT (tanpa UPDATE/DELETE).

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
