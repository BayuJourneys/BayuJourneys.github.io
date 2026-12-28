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
  hero_eyebrow text not null default 'Jurnal Perjalanan Pribadi',
  hero_explore_label text not null default 'Mulai Menjelajahi →',
  hero_gallery_label text not null default 'Lihat Galeri',
  story_count_label text not null default 'Catatan Cerita',
  destination_value text not null default '6+',
  destination_label text not null default 'Destinasi Ikonik',
  season_value text not null default '4',
  season_label text not null default 'Musim Jepang',
  memory_value text not null default '∞',
  memory_label text not null default 'Kenangan',
  latest_eyebrow text not null default 'Terbaru di Jurnal',
  latest_title text not null default 'Cerita Terbaru',
  latest_link_label text not null default 'Lihat semua →',
  journey_eyebrow text not null default 'Arsip Cerita',
  journey_title text not null default 'Semua Perjalanan',
  journey_description text not null default 'Kumpulan catatan tempat, suasana, dan tips kecil dari setiap langkah di Jepang.',
  gallery_eyebrow text not null default 'Arsip Visual',
  gallery_title text not null default 'Galeri Foto',
  gallery_description text not null default 'Sorotan perjalanan dalam beberapa gambar pilihan.',
  about_eyebrow text not null default 'Tentang Jurnal',
  about_title text not null default 'Bayu''s Journey',
  about_quote text not null default '“Perjalanan terbaik bukan hanya tentang seberapa jauh kita melangkah, melainkan seberapa tenang kita mengingat setiap sudutnya.”',
  about_description text not null default 'Bayu''s Journey mendokumentasikan kisah, pemandangan, dan catatan kecil selama menjelajahi Jepang—dari kemegahan Gunung Fuji, ketenangan Kamikochi, hingga suasana klasik Asakusa.',
  route_title text not null default 'Highlight Rute Perjalanan',
  route_1_title text not null default 'Tokyo & Asakusa',
  route_1_description text not null default 'Menyusuri Kuil Senso-ji, gerbang Kaminarimon, dan suasana malam ibu kota.',
  route_2_title text not null default 'Fuji-san & Daisen',
  route_2_description text not null default 'Menikmati siluet simetris Gunung Fuji di timur dan "Hoki Fuji" di barat.',
  route_3_title text not null default 'Alpen Utara',
  route_3_description text not null default 'Udara jernih Kamikochi, Kolam Taisho, dan puncak Happo-One.',
  contact_email text not null default 'halo@bayusjourney.id',
  contact_location text not null default 'Jepang · Indonesia',
  updated_at timestamptz not null default now()
);

alter table public.site_settings
  add column if not exists hero_eyebrow text not null default 'Jurnal Perjalanan Pribadi',
  add column if not exists hero_explore_label text not null default 'Mulai Menjelajahi →',
  add column if not exists hero_gallery_label text not null default 'Lihat Galeri',
  add column if not exists story_count_label text not null default 'Catatan Cerita',
  add column if not exists destination_value text not null default '6+',
  add column if not exists destination_label text not null default 'Destinasi Ikonik',
  add column if not exists season_value text not null default '4',
  add column if not exists season_label text not null default 'Musim Jepang',
  add column if not exists memory_value text not null default '∞',
  add column if not exists memory_label text not null default 'Kenangan',
  add column if not exists latest_eyebrow text not null default 'Terbaru di Jurnal',
  add column if not exists latest_title text not null default 'Cerita Terbaru',
  add column if not exists latest_link_label text not null default 'Lihat semua →',
  add column if not exists journey_eyebrow text not null default 'Arsip Cerita',
  add column if not exists journey_title text not null default 'Semua Perjalanan',
  add column if not exists journey_description text not null default 'Kumpulan catatan tempat, suasana, dan tips kecil dari setiap langkah di Jepang.',
  add column if not exists gallery_eyebrow text not null default 'Arsip Visual',
  add column if not exists gallery_title text not null default 'Galeri Foto',
  add column if not exists gallery_description text not null default 'Sorotan perjalanan dalam beberapa gambar pilihan.',
  add column if not exists about_eyebrow text not null default 'Tentang Jurnal',
  add column if not exists about_title text not null default 'Bayu''s Journey',
  add column if not exists about_quote text not null default '“Perjalanan terbaik bukan hanya tentang seberapa jauh kita melangkah, melainkan seberapa tenang kita mengingat setiap sudutnya.”',
  add column if not exists about_description text not null default 'Bayu''s Journey mendokumentasikan kisah, pemandangan, dan catatan kecil selama menjelajahi Jepang—dari kemegahan Gunung Fuji, ketenangan Kamikochi, hingga suasana klasik Asakusa.',
  add column if not exists route_title text not null default 'Highlight Rute Perjalanan',
  add column if not exists route_1_title text not null default 'Tokyo & Asakusa',
  add column if not exists route_1_description text not null default 'Menyusuri Kuil Senso-ji, gerbang Kaminarimon, dan suasana malam ibu kota.',
  add column if not exists route_2_title text not null default 'Fuji-san & Daisen',
  add column if not exists route_2_description text not null default 'Menikmati siluet simetris Gunung Fuji di timur dan "Hoki Fuji" di barat.',
  add column if not exists route_3_title text not null default 'Alpen Utara',
  add column if not exists route_3_description text not null default 'Udara jernih Kamikochi, Kolam Taisho, dan puncak Happo-One.',
  add column if not exists contact_email text not null default 'halo@bayusjourney.id',
  add column if not exists contact_location text not null default 'Jepang · Indonesia';

alter table public.stories
  add column if not exists best_time text not null default '',
  add column if not exists travel_tips text not null default '';

create table if not exists public.gallery_photos (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  location text not null default '',
  caption text not null default '',
  image_path text not null,
  created_at timestamptz not null default now()
);

alter table public.gallery_photos enable row level security;
grant select on public.gallery_photos to anon, authenticated;
grant insert, update, delete on public.gallery_photos to authenticated;

drop policy if exists "Anyone can read gallery photos" on public.gallery_photos;
create policy "Anyone can read gallery photos"
  on public.gallery_photos for select
  to anon, authenticated
  using (true);

drop policy if exists "Site owner can insert gallery photos" on public.gallery_photos;
create policy "Site owner can insert gallery photos"
  on public.gallery_photos for insert
  to authenticated
  with check (public.is_site_admin());

drop policy if exists "Site owner can update gallery photos" on public.gallery_photos;
create policy "Site owner can update gallery photos"
  on public.gallery_photos for update
  to authenticated
  using (public.is_site_admin())
  with check (public.is_site_admin());

drop policy if exists "Site owner can delete gallery photos" on public.gallery_photos;
create policy "Site owner can delete gallery photos"
  on public.gallery_photos for delete
  to authenticated
  using (public.is_site_admin());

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
