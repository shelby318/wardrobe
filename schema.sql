-- Wardrobe: toko pajangan pakaian (tanpa transaksi)
-- Jalankan di Supabase Dashboard > SQL Editor pada proyek Wardrobe.

create extension if not exists pgcrypto;

create table if not exists public.stores (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 2 and 60),
  description text default '' check (char_length(description) <= 160),
  color text not null default '#ff5a76',
  whatsapp text default '',
  shop_url text default '',
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  store_id uuid not null references public.stores(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 80),
  price_idr bigint not null check (price_idr >= 0),
  garment_type text not null default 'shirt'
    check (garment_type in ('shirt','dress','pants','jacket')),
  color text not null default '#38bdf8',
  description text default '' check (char_length(description) <= 160),
  photo_url text default '',
  created_at timestamptz not null default now()
);

create index if not exists stores_created_idx on public.stores(created_at desc);
create index if not exists products_store_idx on public.products(store_id, created_at);

alter table public.stores enable row level security;
alter table public.products enable row level security;

-- Semua orang boleh melihat pajangan.
drop policy if exists "stores public read" on public.stores;
create policy "stores public read" on public.stores
  for select using (true);

drop policy if exists "products public read" on public.products;
create policy "products public read" on public.products
  for select using (true);

-- Pemilik hanya boleh mengubah toko miliknya sendiri.
drop policy if exists "stores owner insert" on public.stores;
create policy "stores owner insert" on public.stores
  for insert to authenticated with check (auth.uid() = owner_id);

drop policy if exists "stores owner update" on public.stores;
create policy "stores owner update" on public.stores
  for update to authenticated
  using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

drop policy if exists "stores owner delete" on public.stores;
create policy "stores owner delete" on public.stores
  for delete to authenticated using (auth.uid() = owner_id);

-- Pemilik hanya boleh mengubah produk di toko miliknya.
drop policy if exists "products owner insert" on public.products;
create policy "products owner insert" on public.products
  for insert to authenticated with check (
    exists (select 1 from public.stores s
            where s.id = store_id and s.owner_id = auth.uid())
  );

drop policy if exists "products owner update" on public.products;
create policy "products owner update" on public.products
  for update to authenticated
  using (exists (select 1 from public.stores s
                 where s.id = store_id and s.owner_id = auth.uid()))
  with check (exists (select 1 from public.stores s
                      where s.id = store_id and s.owner_id = auth.uid()));

drop policy if exists "products owner delete" on public.products;
create policy "products owner delete" on public.products
  for delete to authenticated using (
    exists (select 1 from public.stores s
            where s.id = store_id and s.owner_id = auth.uid())
  );

-- Bucket foto produk publik (baca publik, tulis hanya pemilik folder user id).
insert into storage.buckets (id, name, public)
values ('product-photos', 'product-photos', true)
on conflict (id) do nothing;

drop policy if exists "product photos public read" on storage.objects;
create policy "product photos public read" on storage.objects
  for select using (bucket_id = 'product-photos');

drop policy if exists "product photos owner insert" on storage.objects;
create policy "product photos owner insert" on storage.objects
  for insert to authenticated with check (
    bucket_id = 'product-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "product photos owner update" on storage.objects;
create policy "product photos owner update" on storage.objects
  for update to authenticated using (
    bucket_id = 'product-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "product photos owner delete" on storage.objects;
create policy "product photos owner delete" on storage.objects
  for delete to authenticated using (
    bucket_id = 'product-photos'
    and (storage.foldername(name))[1] = auth.uid()::text
  );
