-- Indra MART: category photo support + Beauty & Cosmetics category
-- Run once in Supabase SQL Editor on the existing Indra MART project.
-- Safe to re-run: adds the column only if missing and avoids duplicate category names.

alter table public.categories
  add column if not exists image_url text;

insert into public.categories (name)
select 'Beauty & Cosmetics'
where not exists (
  select 1 from public.categories
  where lower(trim(name)) = lower('Beauty & Cosmetics')
);
