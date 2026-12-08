-- Replace the email before executing in Supabase SQL Editor.
create table public.taxi_state (owner uuid primary key references auth.users(id), data jsonb not null, updated_at timestamptz default now());
alter table public.taxi_state enable row level security;
create policy "private owner" on public.taxi_state for all to authenticated using (owner=auth.uid() and lower(auth.jwt()->>'email')=lower('TU_EMAIL@gmail.com')) with check (owner=auth.uid() and lower(auth.jwt()->>'email')=lower('TU_EMAIL@gmail.com'));
