# Panduan Deploy Mie Kocek (GitHub Pages + Supabase)

Cukup 2 akun gratis (**Supabase** dan **GitHub**), tanpa Vercel dan tanpa install aplikasi di HP pembeli.

## Isi Paket ZIP
- `index.html` — Aplikasi web utama Mie Kocek (sudah siap terhubung ke Supabase).
- `config.js` — Tempat memasukkan `SUPABASE_URL` dan `SUPABASE_ANON_KEY`.
- `supabase_schema.sql` — Perintah SQL untuk membuat tabel database di Supabase.
- `manifest.json` — Konfigurasi layar penuh (*standalone*) untuk Chrome Android.
- `icon.png` — Ikon transparan Mangkok Kocok.
- `muzzah_logo_black.png` — Backup logo Muzzah hitam transparan (PNG).

---

## Langkah 1: Siapkan Database di Supabase (Gratis)
1. Buka **https://supabase.com**, login, lalu klik **New Project**.
2. Isi nama project (mis. `mie-kocek`), buat password database, pilih region terdekat (mis. Singapore), lalu klik **Create new project**.
3. Setelah aktif, buka menu **SQL Editor** → **New query**.
4. Salin seluruh isi file **`supabase_schema.sql`**, tempel, lalu klik **Run**.
5. Buka **Project Settings** → **API**, lalu salin dua nilai berikut:
   - **Project URL**
   - **anon / public key**

## Langkah 2: Isi `config.js`
Buka file **`config.js`** lalu ganti nilainya dengan yang disalin dari Supabase:
```js
window.MIE_KOCEK_CONFIG = {
  SUPABASE_URL: 'https://xxxxxxxxxxxx.supabase.co',
  SUPABASE_ANON_KEY: 'eyJhbGciOi...'
};
```
Simpan file `config.js`.

## Langkah 3: Upload ke GitHub & Aktifkan GitHub Pages
1. Buka **https://github.com**, buat **New Repository** (mis. `mie-kocek`), pilih **Public**.
2. Upload semua file dari paket ini ke dalam repository (`index.html`, `config.js`, `manifest.json`, `icon.png`, `supabase_schema.sql`, `muzzah_logo_black.png`).
3. Buka tab **Settings** → menu **Pages**.
4. Di bagian **Build and deployment → Source**, pilih **Deploy from a branch**.
5. Pilih branch **`main`** dan folder **`/ (root)`**, lalu klik **Save**.
6. Tunggu 1–2 menit. Link publikmu akan muncul, misalnya:
   `https://usernamekamu.github.io/mie-kocek/`

## Langkah 4: Cetak Barcode / QR Tempel Gerobak
1. Buka link publikmu di HP/laptop.
2. Klik tombol ikon gembok (**Penjual**) → masukkan PIN kasir (`512364`).
3. Pastikan status di bagian atas Panel Penjual bertuliskan **Database Online Aktif**.
4. Gulir ke **Barcode / QR Tempel Gerobak**, masukkan link publikmu, klik **Buat QR**, lalu klik **Print Stiker**.
5. Tempel stiker di gerobak/meja Mie Kocek.

## Catatan Keamanan
Kebijakan RLS pada skema awal dibuat agar langsung jalan cepat dari web statis. Setelah jumlah pelanggan makin ramai, disarankan menambahkan Supabase Auth (login email/password kasir) agar tombol admin kasir hanya bisa menulis ke database setelah login akun pemilik.
