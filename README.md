# Semar Sakti — Toko Emas Online

Web toko emas persis template Semar Sakti: sidebar Dashboard/Produk/Pesanan/Laporan/
Etalase/Pelanggan/Pengaturan, harga emas per kadar + buyback, grafik penjualan,
laporan omzet/pesanan/gram + CSV, produk/foto/stok diisi klien, keranjang salin
WhatsApp, pelanggan, ulasan pelanggan (form bintang/nama/ulasan di etalase,
admin hapus ulasan di Pengaturan). Footer alamat/kontak belum ditambah,
menunggu detail dari pemilik toko.

## Deploy Vercel gratis
1. Login https://vercel.com (GitHub 0xidan).
2. Add New Project → Import repo ini → Project Name: `semarsakti`.
3. Framework Preset: Other. Root Directory: `./`. Deploy.
4. Hasil: https://semarsakti.vercel.app (kalau nama diambil, Vercel kasih suffix).
5. Nanti ganti domain: Project → Settings → Domains → tambah domain sendiri, ikuti DNS.

## Database
- Tanpa Supabase: data tersimpan di browser admin (localStorage).
- Supabase gratis: buat project di https://supabase.com, jalankan `supabase-schema.sql`
  di SQL Editor, isi `config.js` dengan Project URL + anon key, redeploy.
  Catatan: sinkronisasi penuh produk/pesanan ke Supabase perlu aktivasi setelah
  kredensial project ada; schema + policy baca publik sudah disiapkan, tulis admin
  jangan dibuka ke anon.

## Isi awal
Klien isi harga emas di Pengaturan, lalu produk, foto, dan stok di menu Produk.
Data tersimpan di browser + bisa diunduh/dimuat lewat Data Toko di Pengaturan.
