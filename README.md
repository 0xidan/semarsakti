# Semar Sakti — Toko Emas Online

Web toko emas: etalase, harga emas per kadar + buyback, keranjang/checkout WhatsApp,
admin password, dashboard, produk/foto/stok diisi klien, pesanan, laporan CSV, pelanggan.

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

## Admin pertama
Buka web → Admin → buat password pertama → kasih ke klien.
Klien isi harga emas, nomor WA toko, produk, foto, stok sendiri.
