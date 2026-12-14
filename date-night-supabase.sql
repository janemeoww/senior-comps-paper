-- Run once in Supabase Dashboard → SQL Editor.
create table if not exists public.favorites (
  user_id uuid not null references auth.users(id) on delete cascade,
  place_id text not null,
  name text not null,
  address text not null default '',
  created_at timestamptz not null default now(),
  primary key (user_id, place_id)
);
create table if not exists public.date_plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  details jsonb not null default '{}'::jsonb,
  completed boolean not null default false,
  created_at timestamptz not null default now()
);
create index if not exists date_plans_user_date_idx on public.date_plans(user_id, created_at desc);
alter table public.favorites enable row level security;
alter table public.date_plans enable row level security;
drop policy if exists "Owner can manage favorites" on public.favorites;
create policy "Owner can manage favorites" on public.favorites for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "Owner can manage plans" on public.date_plans;
create policy "Owner can manage plans" on public.date_plans for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
