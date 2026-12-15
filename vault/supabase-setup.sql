-- Vault Supabase database setup
-- Run this in Supabase Dashboard > SQL Editor.
-- This creates one private JSON data row per authenticated user.

create table if not exists public.vault_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.vault_data enable row level security;

drop policy if exists "Users can read their own Vault data"
on public.vault_data;

create policy "Users can read their own Vault data"
on public.vault_data
for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can create their own Vault data"
on public.vault_data;

create policy "Users can create their own Vault data"
on public.vault_data
for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Vault data"
on public.vault_data;

create policy "Users can update their own Vault data"
on public.vault_data
for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

grant select, insert, update
on public.vault_data to authenticated;

revoke all on public.vault_data from anon;
