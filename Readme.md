# Mie Kocek — Hiburan Antrian & Promo Pembeli

Aplikasi web interaktif tanpa instal (cukup scan QR code) untuk pembeli **Mie Kocek (Rp10.000/porsi)** saat menunggu pesanan dibuat. Dilengkapi 3 permainan seru, ekonomi koin & hadiah terjaga, papan peringkat lintas perangkat, validasi voucher kasir, dan intro animasi saat pertama kali dibuka.

**Live App:** https://miekocek.vercel.app

## Fitur Utama

### Untuk Pembeli
- **Intro Animasi & Suara Lucu** — Animasi mangkok bergoyang, dua sumpit mengaduk mie, dan tulisan **Mie Kocek** saat pertama kali membuka aplikasi atau scan QR (diputar sekali per sesi, lengkap dengan tombol *Lewati* dan menghormati tombol *Mute*).
- **Roda Keberuntungan (10 Slot)** — Menggunakan **kode spin 1x pakai** dari penjual. Berisi variasi diskon (Rp500, Rp1.000, Rp2.000 min. 2 porsi), bonus toping mini, dan jackpot gratis 1 porsi.
- **Tangkap Mie & Cabe** — Mini-game tangkap bahan mie dengan mode layar penuh. Batas main **3x/hari** per perangkat.
- **Kocek Mangkok** — Mini-game ketuk cepat dengan efek partikel, getaran ringan, dan mode layar penuh. Batas main **3x/hari** per perangkat.
- **Koin Mie & Tukar Hadiah** — Konversi **50 poin Tangkap = 1 koin** dan **25 kocekan = 1 koin** (batas harian **15 koin/hari**). Koin dapat ditukar bonus toping atau diskon.
- **Voucher Pribadi per Perangkat** — Riwayat voucher pembeli terisolasi per perangkat agar tidak tercampur dengan HP pembeli lain.
- **Papan Peringkat Lintas HP** — Tersambung real-time ke Supabase dengan nama panggilan bebas (tanpa perlu login).

### Untuk Penjual (Panel Kasir)
- Dilindungi **PIN khusus penjual** (tersimpan dalam bentuk hash SHA-256).
- **Stok Kode Spin (+5 Kode Baru)** dengan status `Siap`, `Dikasih`, dan `✓ Terpakai`.
- **Validasi Voucher Pembeli** terpusat — tampilkan semua voucher dari seluruh pembeli untuk pencarian kode dan konfirmasi **Terima**.
- **Kontrol Batas Jackpot** *Gratis 1 Porsi* serta ringkasan statistik putaran & estimasi biaya per spin.
- **Generator QR Code Siap Cetak** langsung dari Panel Penjual.
- **Sinkronisasi Status Database** langsung di bagian atas panel.

## Struktur File

| File | Fungsi |
| --- | --- |
| `index.html` | Aplikasi utama (tampilan, 3 game, intro animasi, suara Web Audio, panel penjual, dan integrasi Supabase) |
| `config.js` | Konfigurasi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` (Publishable key) |
| `supabase_schema.sql` | Skema tabel database Supabase (`spin_codes`, `vouchers`, `leaderboard`, `app_settings`) + aturan RLS |
| `manifest.json` | Konfigurasi PWA (`display: "fullscreen"`) untuk pemasangan ke layar utama HP |
| `icon.png` | Ikon aplikasi `512×512 px` berlatar putih polos |
| `muzzah_logo_black.png` | Aset logo pendukung pada footer |
| `PANDUAN_DEPLOY.md` | Panduan deploy singkat |

## Cara Menjalankan & Deploy

### 1. Siapkan Database Supabase
1. Buat project baru di Supabase.
2. Buka **SQL Editor** → buat query baru → salin dan jalankan isi **`supabase_schema.sql`**.
3. Ambil **Project URL** (*Project Settings → Data API*) dan **Publishable Key** (*Project Settings → API Keys*, format `sb_publishable_...`). **Jangan** gunakan *Secret key* di sisi browser.

### 2. Isi Konfigurasi `config.js`
Buka **`config.js`** di repositori GitHub, lalu sesuaikan nilainya:

```js
window.MIE_KOCEK_CONFIG = {
  SUPABASE_URL: 'https://KODE_PROJECT.supabase.co',
  SUPABASE_ANON_KEY: 'sb_publishable_...'
};
```

> **Penting:** Saat memperbarui `index.html`, `manifest.json`, atau `icon.png` di GitHub, **jangan menimpa `config.js`** agar koneksi Supabase tetap aktif.

### 3. Deploy ke Vercel
1. Hubungkan repositori GitHub ini ke **Vercel** (preset default *Other* / static site, tanpa build command).
2. Setiap perubahan yang di-commit ke branch utama akan otomatis di-deploy ulang oleh Vercel dalam ±30 detik.

## Pemasangan di HP (Full Layar)
Buka `https://miekocek.vercel.app` di **Chrome Android**, ketuk menu **⋮ → Instal aplikasi / Tambahkan ke Layar utama**. Karena `manifest.json` menggunakan mode `"fullscreen"`, aplikasi akan terbuka layar penuh tanpa bar browser dan menggunakan `icon.png` berlatar putih.
