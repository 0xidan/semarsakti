-- Semar Sakti — jalankan SEKALI di Supabase SQL Editor (project gratis)
-- KEAMANAN: sign-up publik HARUS dimatikan (Authentication > Sign In / Providers >
-- "Allow new users to sign up" = OFF). Akun owner dibuat sekali oleh admin di
-- Authentication > Users > Add user. Tanpa itu, siapa pun yang mendaftar menjadi
-- "authenticated" dan mendapat akses owner. Hanya anon key yang boleh di web;
-- service_role JANGAN pernah ditaruh di repo/web.
create table if not exists public.products(id text primary key, data jsonb not null, updated_at timestamptz default now());
create table if not exists public.orders(id text primary key, data jsonb not null, created_at timestamptz default now());
create table if not exists public.reviews(id text primary key, data jsonb not null, created_at timestamptz default now());
create table if not exists public.settings(id int primary key, data jsonb not null, updated_at timestamptz default now());
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.reviews enable row level security;
alter table public.settings enable row level security;
-- Publik (anon saja): baca etalase/harga/ulasan, kirim pesanan & ulasan.
-- Anon TIDAK bisa baca pesanan, tulis produk/harga/pengaturan, ubah/hapus apa pun.
drop policy if exists "public read products" on public.products;
create policy "public read products" on public.products for select to anon using(true);
drop policy if exists "public read settings" on public.settings;
create policy "public read settings" on public.settings for select to anon using(true);
drop policy if exists "public read reviews" on public.reviews;
create policy "public read reviews" on public.reviews for select to anon using(true);
drop policy if exists "public insert orders" on public.orders;
create policy "public insert orders" on public.orders for insert to anon with check(true);
drop policy if exists "public insert reviews" on public.reviews;
create policy "public insert reviews" on public.reviews for insert to anon with check(true);
-- Owner login (Supabase Auth, sign-up publik OFF): akses penuh semua tabel.
-- PENTING sebelum ganti email owner di Pengaturan web: jalankan schema versi ini
-- SEKALI di SQL Editor. Policy lama terkunci ke email lama; versi ini mengunci
-- ke ID akun owner (auth.uid), jadi ganti email tidak membuat owner kekunci keluar.
create table if not exists public.owner_account(id uuid primary key);
alter table public.owner_account enable row level security;
revoke all on public.owner_account from public, anon, authenticated;
insert into public.owner_account(id)
  select id from auth.users where email='idantrinata23@gmail.com'
  on conflict (id) do nothing;
create or replace function public.is_owner() returns boolean
language sql stable security definer set search_path=public,auth as $$
  select exists(select 1 from public.owner_account where id=auth.uid())
      or coalesce(auth.jwt()->>'email','')='idantrinata23@gmail.com'
$$;
revoke all on function public.is_owner() from public, anon;
grant execute on function public.is_owner() to authenticated;
drop policy if exists "owner all products" on public.products;
create policy "owner all products" on public.products for all to authenticated using (public.is_owner()) with check (public.is_owner());
drop policy if exists "owner all orders" on public.orders;
create policy "owner all orders" on public.orders for all to authenticated using (public.is_owner()) with check (public.is_owner());
drop policy if exists "owner all reviews" on public.reviews;
create policy "owner all reviews" on public.reviews for all to authenticated using (public.is_owner()) with check (public.is_owner());
drop policy if exists "owner all settings" on public.settings;
create policy "owner all settings" on public.settings for all to authenticated using (public.is_owner()) with check (public.is_owner());
-- Least-privilege grants: cabut semua, beri hanya yang dibutuhkan
revoke all on public.products, public.orders, public.reviews, public.settings from public, anon, authenticated;
grant select on public.products, public.settings, public.reviews to anon;
grant insert on public.orders, public.reviews to anon;
grant select, insert, update, delete on public.products, public.orders, public.reviews, public.settings to authenticated;
alter default privileges for role postgres in schema public revoke all on tables from anon;
-- Validasi input di database (anti payload raksasa / tipe salah / spam teks panjang)
do $$
begin
  if not exists (select 1 from pg_constraint where conname='products_valid') then
    alter table public.products add constraint products_valid check (id ~ '^[A-Za-z0-9_-]{1,100}$' and jsonb_typeof(data)='object' and pg_column_size(data) <= 2097152);
  end if;
  if not exists (select 1 from pg_constraint where conname='settings_valid') then
    alter table public.settings add constraint settings_valid check (id = 1 and jsonb_typeof(data)='object' and pg_column_size(data) <= 1048576);
  end if;
  if not exists (select 1 from pg_constraint where conname='orders_valid') then
    alter table public.orders add constraint orders_valid check (id ~ '^[A-Za-z0-9_-]{3,80}$' and jsonb_typeof(data)='object' and pg_column_size(data) <= 32768 and length(coalesce(data->>'name','')) <= 100 and length(coalesce(data->>'phone','')) <= 30 and length(coalesce(data->>'address','')) <= 500 and length(coalesce(data->>'addr','')) <= 500 and length(coalesce(data->>'note','')) <= 1000);
  end if;
  if not exists (select 1 from pg_constraint where conname='reviews_valid') then
    alter table public.reviews add constraint reviews_valid check (id ~ '^[A-Za-z0-9_-]{3,80}$' and jsonb_typeof(data)='object' and pg_column_size(data) <= 16384 and length(coalesce(data->>'name','')) <= 100 and length(coalesce(data->>'text','')) <= 2000 and (not (data ? 'rating') or (case when jsonb_typeof(data->'rating')='number' then (data->>'rating')::numeric between 1 and 5 else false end)));
  end if;
end $$;
