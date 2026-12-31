-- Interior Rolas — Supabase schema
-- Jalankan sekali di SQL Editor project Supabase akun cakbudi.
-- Setelah itu: Authentication > Users > Add user untuk admin,
-- lalu masukkan email admin ke tabel admin_users (contoh di bawah).

create table if not exists public.site_content (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.admin_users (
  email text primary key,
  created_at timestamptz not null default now()
);

alter table public.site_content enable row level security;
alter table public.admin_users enable row level security;

create or replace function public.is_interiorolas_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.admin_users
    where lower(email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

drop policy if exists "site_content_public_read" on public.site_content;
create policy "site_content_public_read"
on public.site_content for select
using (true);

drop policy if exists "site_content_admin_insert" on public.site_content;
create policy "site_content_admin_insert"
on public.site_content for insert
with check (public.is_interiorolas_admin());

drop policy if exists "site_content_admin_update" on public.site_content;
create policy "site_content_admin_update"
on public.site_content for update
using (public.is_interiorolas_admin())
with check (public.is_interiorolas_admin());

insert into public.site_content (id, data)
values ('main', '{}'::jsonb)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('interiorolas-images', 'interiorolas-images', true)
on conflict (id) do update set public = true;

drop policy if exists "interiorolas_images_public_read" on storage.objects;
create policy "interiorolas_images_public_read"
on storage.objects for select
using (bucket_id = 'interiorolas-images');

drop policy if exists "interiorolas_images_admin_insert" on storage.objects;
create policy "interiorolas_images_admin_insert"
on storage.objects for insert
with check (bucket_id = 'interiorolas-images' and public.is_interiorolas_admin());

drop policy if exists "interiorolas_images_admin_update" on storage.objects;
create policy "interiorolas_images_admin_update"
on storage.objects for update
using (bucket_id = 'interiorolas-images' and public.is_interiorolas_admin())
with check (bucket_id = 'interiorolas-images' and public.is_interiorolas_admin());

drop policy if exists "interiorolas_images_admin_delete" on storage.objects;
create policy "interiorolas_images_admin_delete"
on storage.objects for delete
using (bucket_id = 'interiorolas-images' and public.is_interiorolas_admin());

-- GANTI email ini dengan email admin Supabase Auth, lalu jalankan baris ini:
-- insert into public.admin_users (email) values ('cakbudi@gmail.com')
-- on conflict (email) do nothing;
