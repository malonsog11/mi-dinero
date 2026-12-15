-- Pega esto en Supabase → SQL Editor → New query → Run
create table if not exists public.midinero (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.midinero enable row level security;

-- Cada usuario solo puede ver y modificar su propia fila
drop policy if exists "propios datos" on public.midinero;
create policy "propios datos" on public.midinero
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
