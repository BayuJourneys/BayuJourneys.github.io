-- Run this once in Supabase SQL Editor.
-- Replace OWNER_EMAIL_HERE with the email used for the owner's Supabase login.
-- Create that owner account first in Supabase Authentication > Users.
-- Then run supabase-home-settings.sql to enable editing the homepage and author profile.

create table if not exists public.stories (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  city text not null,
  visit_date date not null,
  excerpt text not null default '',
  image_path text,
  created_at timestamptz not null default now()
);

create table if not exists public.site_admins (
  email text primary key
);

alter table public.stories enable row level security;
alter table public.site_admins enable row level security;
revoke all on public.site_admins from anon, authenticated;
grant select on public.stories to anon, authenticated;
grant insert, update, delete on public.stories to authenticated;

insert into public.site_admins (email)
values (lower('OWNER_EMAIL_HERE'))
on conflict (email) do nothing;

create or replace function public.is_site_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.site_admins
    where lower(email) = lower((select auth.jwt() ->> 'email'))
  );
$$;

revoke all on function public.is_site_admin() from public;
grant execute on function public.is_site_admin() to authenticated;

drop policy if exists "Anyone can read stories" on public.stories;
create policy "Anyone can read stories"
  on public.stories for select
  to anon, authenticated
  using (true);

drop policy if exists "Site owner can insert stories" on public.stories;
create policy "Site owner can insert stories"
  on public.stories for insert
  to authenticated
  with check (public.is_site_admin());

drop policy if exists "Site owner can update stories" on public.stories;
create policy "Site owner can update stories"
  on public.stories for update
  to authenticated
  using (public.is_site_admin())
  with check (public.is_site_admin());

drop policy if exists "Site owner can delete stories" on public.stories;
create policy "Site owner can delete stories"
  on public.stories for delete
  to authenticated
  using (public.is_site_admin());

insert into storage.buckets (id, name, public)
values ('bayu-journey', 'bayu-journey', true)
on conflict (id) do update set public = true;

drop policy if exists "Site owner can upload journey photos" on storage.objects;
create policy "Site owner can upload journey photos"
  on storage.objects for insert
  to authenticated
  with check (bucket_id = 'bayu-journey' and public.is_site_admin());

drop policy if exists "Site owner can update journey photos" on storage.objects;
create policy "Site owner can update journey photos"
  on storage.objects for update
  to authenticated
  using (bucket_id = 'bayu-journey' and public.is_site_admin())
  with check (bucket_id = 'bayu-journey' and public.is_site_admin());

drop policy if exists "Site owner can delete journey photos" on storage.objects;
create policy "Site owner can delete journey photos"
  on storage.objects for delete
  to authenticated
  using (bucket_id = 'bayu-journey' and public.is_site_admin());

insert into public.stories (id, title, city, visit_date, excerpt, image_path)
values
  ('00000000-0000-4000-8000-000000000001', 'Sepi yang Ramai di Asakusa', 'Tokyo', '2025-04-14', '', null),
  ('00000000-0000-4000-8000-000000000002', 'Embun Pagi di Kawaguchiko', 'Fuji', '2025-04-08', '', null),
  ('00000000-0000-4000-8000-000000000003', 'Jalan Hijau Kamikochi', 'Kamikochi', '2025-05-22', '', null),
  ('00000000-0000-4000-8000-000000000004', 'Hokkaido di Bawah Salju', 'Hokkaido', '2025-02-18', '', null),
  ('00000000-0000-4000-8000-000000000005', 'Keheningan Kuil Kyoto', 'Kyoto', '2025-03-03', '', null),
  ('00000000-0000-4000-8000-000000000006', 'Langit Biru Happo-One', 'Hakuba', '2025-01-29', '', null)
on conflict (id) do nothing;
