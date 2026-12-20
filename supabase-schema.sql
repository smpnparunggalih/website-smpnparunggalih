-- ============================================================
-- Skema Supabase untuk Website SMPN Parunggalih Satu Atap
-- Cara pakai: buka proyek Supabase -> SQL Editor -> New query,
-- tempel seluruh isi file ini, lalu klik Run. Sekali saja.
-- ============================================================

-- 1) Tabel isi website: satu baris (id = 1), seluruh isi web
--    tersimpan sebagai JSON di kolom data. Karena JSON, bagian
--    baru (guru, agenda, testimoni, video profil, SPMB, dll.)
--    tidak memerlukan perubahan skema — cukup jalankan file ini
--    sekali saja, walau isi web bertambah di kemudian hari.
create table if not exists public.konten (
  id int primary key,
  data jsonb not null default '{}'::jsonb,
  diperbarui timestamptz not null default now()
);

insert into public.konten (id, data)
values (1, '{}'::jsonb)
on conflict (id) do nothing;

-- 2) Keamanan baris (RLS):
--    - Publik (tanpa login) HANYA boleh membaca.
--    - Pengguna yang login (admin) boleh membaca dan mengubah.
alter table public.konten enable row level security;

drop policy if exists "publik boleh baca konten" on public.konten;
create policy "publik boleh baca konten"
  on public.konten for select
  to anon, authenticated
  using (true);

drop policy if exists "admin boleh ubah konten" on public.konten;
create policy "admin boleh ubah konten"
  on public.konten for update
  to authenticated
  using (true)
  with check (true);

-- 3) Bucket foto: publik boleh melihat foto,
--    hanya admin login yang boleh unggah/ganti/hapus.
insert into storage.buckets (id, name, public)
values ('foto', 'foto', true)
on conflict (id) do nothing;

drop policy if exists "publik boleh lihat foto" on storage.objects;
create policy "publik boleh lihat foto"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id = 'foto');

drop policy if exists "admin boleh unggah foto" on storage.objects;
create policy "admin boleh unggah foto"
  on storage.objects for insert
  to authenticated
  with check (bucket_id = 'foto');

drop policy if exists "admin boleh ganti foto" on storage.objects;
create policy "admin boleh ganti foto"
  on storage.objects for update
  to authenticated
  using (bucket_id = 'foto')
  with check (bucket_id = 'foto');

drop policy if exists "admin boleh hapus foto" on storage.objects;
create policy "admin boleh hapus foto"
  on storage.objects for delete
  to authenticated
  using (bucket_id = 'foto');
