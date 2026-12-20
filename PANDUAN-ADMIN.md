# Panduan Admin Website SMPN Parunggalih Satu Atap

Website ini punya dua mode:

| Mode | Kapan dipakai | Isi tersimpan di | Login admin |
|---|---|---|---|
| **Demo lokal** (sekarang) | Mencoba-coba sebelum online | Browser ini saja | Password `admin123` |
| **Online** (Supabase) | Setelah setup di bawah selesai | Supabase (gratis) | Email + password admin |

Badge di pojok kanan atas laman admin menunjukkan mode yang sedang aktif:
kuning = demo lokal, hijau = online.

## Cara mencoba mode demo lokal

1. Buka file `admin.html` di browser (atau jalankan server lokal, lihat README).
2. Login dengan password `admin123`.
3. Ubah isi apa pun, tekan **SIMPAN SEMUA PERUBAHAN**, lalu buka `index.html`
   untuk melihat hasilnya. Perubahan hanya ada di browser ini.

Semua isi bisa diganti dari admin: nama/slogan/logo/maskot, judul dan foto
pembuka, strip berjalan, keunggulan singkat, tentang sekolah, angka
statistik (peserta didik, guru & staf, ruang kelas, ekstrakurikuler,
tahun berdiri, akreditasi), video profil (tautan YouTube), SPMB online
(tautan formulir pendaftaran), sambutan + foto kepala sekolah,
visi + pilar, kearifan lokal, daftar guru (tambah/ubah/hapus + foto),
agenda kegiatan, keunggulan kami, profil (termasuk NPSN dan akreditasi),
pengumuman (tambah/ubah/hapus), testimoni orang tua, galeri foto,
informasi cepat, kontak, nomor WhatsApp tombol melayang, dan peta.
Foto yang diunggah otomatis dikecilkan supaya web tetap ringan.

Bagian yang masih berlabel CONTOH/titik-titik (angka statistik, nama guru,
agenda, testimoni, kontak) adalah contoh tampilan — ganti dengan data asli
sekolah lewat admin sebelum web ditayangkan resmi.

Di bagian bawah ada **Ganti Password** dan **Backup & Pulihkan Isi**
(unduh file JSON sebagai cadangan; pulihkan dengan memilih file itu lalu Simpan).

## Setup mode online (sekali saja, ±15 menit)

### 1. Buat proyek Supabase gratis
1. Buka https://supabase.com, daftar/masuk (bisa pakai akun Google).
2. Klik **New project**, beri nama misalnya `website-smpnparunggalih`,
   buat password database yang kuat dan simpan baik-baik
   (password ini untuk database, bukan untuk login admin web).
3. Pilih region **Southeast Asia (Singapore)** supaya dekat, lalu **Create**.
   Tunggu ±2 menit sampai proyek siap.

### 2. Jalankan skema
1. Di menu kiri buka **SQL Editor** → **New query**.
2. Tempel seluruh isi file `supabase-schema.sql`, klik **Run**.
   Ini membuat tabel isi web, aturan keamanan (publik hanya baca,
   admin login bisa ubah), dan tempat penyimpanan foto.

### 3. Buat akun admin web
1. Menu kiri **Authentication** → **Users** → **Add user** →
   **Create new user**.
2. Isi email admin sekolah dan password yang kuat, centang
   **Auto Confirm User**, klik **Create user**.
3. Matikan pendaftaran publik supaya tidak ada orang lain yang bisa
   membuat akun: **Authentication** → **Sign In / Providers** →
   **Email** → matikan **Allow new users to sign up**, simpan.
   (Penting: siapa pun yang punya akun login bisa mengubah isi web,
   jadi akun hanya untuk admin sekolah.)

### 4. Hubungkan website ke Supabase
1. Di Supabase buka **Project Settings** → **API**.
2. Salin **Project URL** dan **anon public** key.
3. Buka file `config.js`, isi keduanya:
   ```js
   window.KONFIG = {
     supabaseUrl: "https://xxxxxxxx.supabase.co",
     supabaseAnonKey: "eyJhbGciOi..."
   };
   ```
   Anon key aman ditaruh di file ini karena dilindungi aturan keamanan:
   publik hanya bisa membaca.
4. Unggah ulang file web (termasuk `config.js` yang baru) ke
   GitHub Pages / Cloudflare Pages.
5. Buka `admin.html` di domain sekolah, badge harus hijau
   **MODE ONLINE**, login dengan email + password langkah 3.
6. Tekan **SIMPAN** sekali supaya isi awal tersimpan ke Supabase,
   lalu ubah isi sesuka hati. Foto yang diunggah tersimpan di
   Supabase Storage bucket `foto`.

### Catatan paket gratis Supabase
- Proyek gratis bisa **ter-pause** bila tidak ada aktivitas ±7 hari.
  Website sekolah yang dibuka pengunjung setiap hari tidak akan pause;
  bila pause, buka dashboard Supabase dan klik **Resume**.
- Kapasitas gratis: database 500 MB dan penyimpanan foto 1 GB,
  jauh lebih dari cukup untuk website sekolah.

## Hosting gratis + domain sekolah
1. Unggah isi folder ini ke **GitHub Pages** atau **Cloudflare Pages**.
2. Di Rumahweb (tempat domain `smpnparunggalih.sch.id` didaftarkan),
   arahkan DNS domain ke hosting tersebut mengikuti petunjuk
   GitHub Pages / Cloudflare Pages (record A/CNAME).
3. Tunggu DNS menyebar (±1 jam), aktifkan HTTPS di pengaturan hosting.
