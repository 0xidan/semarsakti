-- Jalankan di Supabase SQL Editor (project gratis)
create table if not exists products(id bigint primary key,name text,cat text,karat text,weight numeric,cost numeric,stock int,photo text);
create table if not exists orders(id bigint generated always as identity primary key,created_at timestamptz default now(),name text,phone text,items jsonb,total numeric,status text default 'Baru');
create table if not exists settings(id int primary key default 1,data jsonb);
alter table products enable row level security;
alter table orders enable row level security;
alter table settings enable row level security;
create policy "public read products" on products for select using(true);
create policy "public read settings" on settings for select using(true);
create policy "public insert orders" on orders for insert with check(true);
-- Tulis produk/harga hanya lewat service role / admin terverifikasi. Jangan beri anon write.
