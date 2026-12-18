# Semar Sakti — Toko Emas Online

Web toko emas persis template Semar Sakti: sidebar Dashboard/Produk/Pesanan/Laporan/
Etalase/Pelanggan/Pengaturan, harga emas per kadar + buyback, grafik penjualan,
laporan omzet/pesanan/gram + CSV, produk/foto/stok diisi klien, keranjang salin
WhatsApp, pelanggan, ulasan pelanggan (form bintang/nama/ulasan di etalase,
admin hapus ulasan di Pengaturan). Login owner: link publik
https://semarsakti.vercel.app hanya menampilkan etalase, keranjang/beli, dan
ulasan — tanpa sidebar admin dan tanpa tombol login sama sekali.
Link owner terpisah: https://semarsakti.vercel.app/?owner=1 (atau /owner.html)
membuka login password owner; setelah login menu
Dashboard/Produk/Pesanan/Laporan/Pelanggan/Pengaturan muncul (login email+password owner Supabase, ganti email/password di Pengaturan web, ada tombol Keluar). Footer alamat/kontak belum ditambah,
menunggu detail dari pemilik toko.

## Deploy Vercel gratis
1. Login https://vercel.com (GitHub 0xidan).
2. Add New Project → Import repo ini → Project Name: `semarsakti`.
3. Framework Preset: Other. Root Directory: `./`. Deploy.
4. Hasil: https://semarsakti.vercel.app (kalau nama diambil, Vercel kasih suffix).
5. Nanti ganti domain: Project → Settings → Domains → tambah domain sendiri, ikuti DNS.

## Database
- Tanpa Supabase: login owner tidak tersedia (password lokal demo sudah dihapus);
  data hanya cache browser. Wajib Supabase untuk login owner global.
- Supabase gratis: buat project di https://supabase.com, jalankan `supabase-schema.sql`
  di SQL Editor, isi `config.js` dengan Project URL + anon key, redeploy.
  Catatan: sinkronisasi penuh produk/pesanan ke Supabase perlu aktivasi setelah
  kredensial project ada; schema + policy baca publik sudah disiapkan, tulis admin
  jangan dibuka ke anon.

## Isi awal
Klien isi harga emas di Pengaturan, lalu produk, foto, dan stok di menu Produk.
Data tersimpan di browser + bisa diunduh/dimuat lewat Data Toko di Pengaturan.

## Database Supabase (login owner global semua perangkat)
1. supabase.com → Start your project → login GitHub → New project: nama `semarsakti`, region Singapore, buat Database Password (simpan sendiri, jangan kirim ke chat).
2. SQL Editor → paste isi `supabase-schema.sql` → Run.
3. Authentication → Providers → Email: matikan "Confirm email" DAN matikan "Allow new users to sign up" (pendaftaran publik OFF demi keamanan; kalau ON siapa pun bisa daftar dan jadi owner), atau konfirmasi lewat email.
4. Settings → API: copy Project URL + anon public key → isi `config.js` (anon key aman publik, dilindungi RLS). JANGAN pakai service_role key.
5. Push → Vercel auto-deploy. Buat akun owner sekali di Supabase Authentication → Users → Add user (email+password owner, centang Auto Confirm User; hanya 1 user owner, jangan buat akun lain), lalu buka /?owner=1 → Login Owner; di HP lain tinggal Login Owner email+password sama.

6. Ganti email/password owner: login /?owner=1 → Pengaturan → Keamanan Owner.
   Isi password sekarang, lalu Ganti Email (klik link konfirmasi di inbox email
   baru, dan email lama bila diminta) atau Ganti Password (min. 12 karakter,
   huruf besar/kecil, angka, simbol). SEBELUM ganti email pertama kali, jalankan
   ulang `supabase-schema.sql` versi terbaru di SQL Editor sekali supaya policy
   terkunci ke ID akun owner, bukan email lama.
