-- Semar Sakti — jalankan SEKALI di Supabase SQL Editor (project gratis)
create table if not exists public.products(id text primary key, data jsonb not null, updated_at timestamptz default now());
create table if not exists public.orders(id text primary key, data jsonb not null, created_at timestamptz default now());
create table if not exists public.reviews(id text primary key, data jsonb not null, created_at timestamptz default now());
create table if not exists public.settings(id int primary key, data jsonb not null, updated_at timestamptz default now());
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.reviews enable row level security;
alter table public.settings enable row level security;
-- Publik: baca etalase/harga/ulasan, kirim pesanan & ulasan
drop policy if exists "public read products" on public.products;
create policy "public read products" on public.products for select using(true);
drop policy if exists "public read settings" on public.settings;
create policy "public read settings" on public.settings for select using(true);
drop policy if exists "public read reviews" on public.reviews;
create policy "public read reviews" on public.reviews for select using(true);
drop policy if exists "public insert orders" on public.orders;
create policy "public insert orders" on public.orders for insert with check(true);
drop policy if exists "public insert reviews" on public.reviews;
create policy "public insert reviews" on public.reviews for insert with check(true);
-- Owner login (Supabase Auth): akses penuh semua tabel
drop policy if exists "owner all products" on public.products;
create policy "owner all products" on public.products for all to authenticated using(true) with check(true);
drop policy if exists "owner all orders" on public.orders;
create policy "owner all orders" on public.orders for all to authenticated using(true) with check(true);
drop policy if exists "owner all reviews" on public.reviews;
create policy "owner all reviews" on public.reviews for all to authenticated using(true) with check(true);
drop policy if exists "owner all settings" on public.settings;
create policy "owner all settings" on public.settings for all to authenticated using(true) with check(true);
