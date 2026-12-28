-- Run this once in Supabase SQL Editor after supabase-setup.sql.

create table if not exists public.site_settings (
  id integer primary key check (id = 1),
  hero_title text not null,
  hero_description text not null,
  hero_image_path text,
  hero_image_url text,
  author_name text not null,
  author_bio text not null,
  author_photo_path text,
  author_photo_url text,
  updated_at timestamptz not null default now()
);

alter table public.site_settings enable row level security;
grant select on public.site_settings to anon, authenticated;
grant update on public.site_settings to authenticated;

drop policy if exists "Anyone can read site settings" on public.site_settings;
create policy "Anyone can read site settings"
  on public.site_settings for select
  to anon, authenticated
  using (true);

drop policy if exists "Site owner can update site settings" on public.site_settings;
create policy "Site owner can update site settings"
  on public.site_settings for update
  to authenticated
  using (public.is_site_admin())
  with check (public.is_site_admin());

insert into public.site_settings (
  id, hero_title, hero_description, hero_image_path, hero_image_url,
  author_name, author_bio, author_photo_path, author_photo_url
)
values (
  1,
  'Di Bawah Bayang-Bayang & Sudut Negeri Sakura',
  'Catatan menyusuri kota klasik, kuil bersejarah, pegunungan Alpen Jepang, dan sudut tenang yang meninggalkan cerita.',
  null,
  'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?auto=format&fit=crop&w=1600&q=80',
  'Bayu',
  'Jurnal perjalanan pribadi menjelajahi kota, kuil, dan pegunungan di Jepang.',
  null,
  null
)
on conflict (id) do nothing;
