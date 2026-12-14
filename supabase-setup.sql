-- Coach endurance : table des données de chaque utilisateur.
-- À coller dans Supabase › SQL Editor › New query, puis « Run ».
create table if not exists public.coach_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  profile jsonb not null default '{}'::jsonb,
  logs jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.coach_data enable row level security;
-- Chaque utilisateur ne voit et ne modifie que sa propre ligne.
create policy "lecture de ses donnees" on public.coach_data for select using (auth.uid() = user_id);
create policy "creation de ses donnees" on public.coach_data for insert with check (auth.uid() = user_id);
create policy "modification de ses donnees" on public.coach_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "suppression de ses donnees" on public.coach_data for delete using (auth.uid() = user_id);
