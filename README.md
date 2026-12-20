# Website SMPN Parunggalih Satu Atap

Website profil sekolah tema pendidikan + kearifan lokal jagung,
dengan laman admin untuk mengganti semua isi tanpa mengubah kode.

## Arsitektur (hosting gratis)
- Halaman publik `index.html` + laman admin `admin.html`: file statis,
  diunggah ke **GitHub Pages** atau **Cloudflare Pages** (gratis).
- Isi web dan foto: **Supabase** gratis (tabel `konten` + Storage `foto`),
  login admin memakai Supabase Auth, keamanan RLS:
  publik hanya membaca, admin login bisa mengubah.
- Domain `smpnparunggalih.sch.id` dari Rumahweb diarahkan (DNS) ke hosting.

## Dua mode
- **Online** (bawaan paket ini sekarang, `config.js` sudah diisi proyek
  Supabase `website-smpnparunggalih`): login admin memakai email sekolah
  + password Supabase Auth, perubahan tampil untuk semua pengunjung.
  Panduan lengkap: **PANDUAN-ADMIN.md**, skema database:
  **supabase-schema.sql**.
- **Demo lokal** (bila `config.js` dikosongkan): buka `admin.html`,
  login password `admin123`, perubahan tersimpan di browser itu saja.

## Tes lokal
Jalankan server statis dari folder ini, misalnya:
`python3 -m http.server 8000` lalu buka `http://localhost:8000`
(web) dan `http://localhost:8000/admin.html` (admin demo).

## Isi halaman
Pembuka + keunggulan singkat, tentang sekolah + statistik lengkap
(peserta didik, guru & staf, ruang kelas, ekstrakurikuler, tahun berdiri,
akreditasi), video profil YouTube, SPMB online, sambutan kepala sekolah,
visi, kearifan lokal jagung, daftar guru, agenda kegiatan, keunggulan kami,
profil, pengumuman, testimoni orang tua, galeri, informasi cepat, kontak,
dan tombol WhatsApp melayang. Semua bisa diganti dari laman admin.

## Yang masih perlu dilengkapi sekolah (lewat laman admin)
- NPSN, akreditasi, alamat, telepon/WhatsApp, email, peta
  (foto kepala sekolah Tohir, S.Si., M.Pd. sudah terpasang sebagai
  bawaan dan tetap bisa diganti dari laman admin)
- Angka statistik asli, nama + foto guru asli, agenda asli,
  testimoni asli, tautan video profil dan SPMB, pengumuman asli,
  foto galeri asli (gambar saat ini ilustrasi, kecuali maskot
  Si Kaca & Si Kaci). Bagian berlabel CONTOH/titik-titik adalah
  contoh tampilan, bukan data asli.
