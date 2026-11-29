-- A&F GreenRoots Farms Ltd cloud schema and security policies
-- Run this in Supabase SQL Editor for project dwayjzbobbaofzzjahea.
-- Safe to re-run: adds missing columns and replaces only GreenRoots policies.

create extension if not exists pgcrypto;

create table if not exists public.farms (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  owner_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.farms add column if not exists name text;
alter table public.farms add column if not exists owner_id uuid references auth.users(id) on delete cascade;
alter table public.farms add column if not exists created_at timestamptz not null default now();

create table if not exists public.farm_members (
  farm_id uuid not null references public.farms(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'Employee',
  active boolean not null default true,
  created_at timestamptz not null default now(),
  primary key (farm_id, user_id)
);

alter table public.farm_members add column if not exists role text not null default 'Employee';
alter table public.farm_members add column if not exists active boolean not null default true;
alter table public.farm_members add column if not exists created_at timestamptz not null default now();

create table if not exists public.farm_records (
  id uuid primary key default gen_random_uuid(),
  farm_id uuid not null references public.farms(id) on delete cascade,
  module text not null,
  local_id text not null,
  record jsonb not null default '{}'::jsonb,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  unique (farm_id, module, local_id)
);

alter table public.farm_records add column if not exists module text;
alter table public.farm_records add column if not exists local_id text;
alter table public.farm_records add column if not exists record jsonb not null default '{}'::jsonb;
alter table public.farm_records add column if not exists updated_by uuid references auth.users(id) on delete set null;
alter table public.farm_records add column if not exists updated_at timestamptz not null default now();
alter table public.farm_records add column if not exists deleted_at timestamptz;

create unique index if not exists farm_records_farm_module_local_uidx
  on public.farm_records (farm_id, module, local_id);
create index if not exists farm_members_user_active_idx
  on public.farm_members (user_id, active);
create index if not exists farm_records_farm_updated_idx
  on public.farm_records (farm_id, updated_at desc);

alter table public.farms enable row level security;
alter table public.farm_members enable row level security;
alter table public.farm_records enable row level security;

grant usage on schema public to authenticated;
grant select, insert, update on public.farms to authenticated;
grant select, insert, update on public.farm_members to authenticated;
grant select, insert, update, delete on public.farm_records to authenticated;

-- Helper functions use the table owner's privileges to avoid recursive RLS checks.
create or replace function public.greenroots_is_member(target_farm uuid)
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1 from public.farm_members m
    where m.farm_id = target_farm and m.user_id = auth.uid() and m.active = true
  );
$$;

create or replace function public.greenroots_is_owner(target_farm uuid)
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1 from public.farms f
    where f.id = target_farm and f.owner_id = auth.uid()
  );
$$;

grant execute on function public.greenroots_is_member(uuid) to authenticated;
grant execute on function public.greenroots_is_owner(uuid) to authenticated;

-- Remove previous policies with these names so this script can be re-run.
drop policy if exists "greenroots_farms_select_member" on public.farms;
drop policy if exists "greenroots_farms_insert_owner" on public.farms;
drop policy if exists "greenroots_farms_update_owner" on public.farms;
drop policy if exists "greenroots_members_select_self_or_farm" on public.farm_members;
drop policy if exists "greenroots_members_insert_owner_or_self" on public.farm_members;
drop policy if exists "greenroots_members_update_owner" on public.farm_members;
drop policy if exists "greenroots_records_member_select" on public.farm_records;
drop policy if exists "greenroots_records_member_insert" on public.farm_records;
drop policy if exists "greenroots_records_member_update" on public.farm_records;
drop policy if exists "greenroots_records_member_delete" on public.farm_records;

create policy "greenroots_farms_select_member" on public.farms
for select to authenticated
using (owner_id = auth.uid() or public.greenroots_is_member(farms.id));

create policy "greenroots_farms_insert_owner" on public.farms
for insert to authenticated
with check (owner_id = auth.uid());

create policy "greenroots_farms_update_owner" on public.farms
for update to authenticated
using (owner_id = auth.uid()) with check (owner_id = auth.uid());

create policy "greenroots_members_select_self_or_farm" on public.farm_members
for select to authenticated
using (user_id = auth.uid() or public.greenroots_is_member(farm_members.farm_id));

create policy "greenroots_members_insert_owner_or_self" on public.farm_members
for insert to authenticated
with check (user_id = auth.uid() and public.greenroots_is_owner(farm_members.farm_id));

create policy "greenroots_members_update_owner" on public.farm_members
for update to authenticated
using (public.greenroots_is_owner(farm_members.farm_id))
with check (public.greenroots_is_owner(farm_members.farm_id));

create policy "greenroots_records_member_select" on public.farm_records
for select to authenticated
using (public.greenroots_is_member(farm_records.farm_id));

create policy "greenroots_records_member_insert" on public.farm_records
for insert to authenticated
with check (public.greenroots_is_member(farm_records.farm_id)
  and (updated_by is null or updated_by = auth.uid()));

create policy "greenroots_records_member_update" on public.farm_records
for update to authenticated
using (public.greenroots_is_member(farm_records.farm_id))
with check (public.greenroots_is_member(farm_records.farm_id)
  and (updated_by is null or updated_by = auth.uid()));

create policy "greenroots_records_member_delete" on public.farm_records
for delete to authenticated
using (public.greenroots_is_member(farm_records.farm_id));
