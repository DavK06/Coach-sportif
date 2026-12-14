-- Coach endurance : table des données de chaque utilisateur.
-- À coller dans Supabase › SQL Editor › New query, puis « Run ». Peut être relancé sans risque.
create table if not exists public.coach_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  profile jsonb not null default '{}'::jsonb,
  logs jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.coach_data enable row level security;
-- Autorise les utilisateurs connectés à utiliser la table (les règles ci-dessous limitent à leurs propres données).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.coach_data to authenticated;
-- Chaque utilisateur ne voit et ne modifie que sa propre ligne.
drop policy if exists "lecture de ses donnees" on public.coach_data;
drop policy if exists "creation de ses donnees" on public.coach_data;
drop policy if exists "modification de ses donnees" on public.coach_data;
drop policy if exists "suppression de ses donnees" on public.coach_data;
create policy "lecture de ses donnees" on public.coach_data for select to authenticated using (auth.uid() = user_id);
create policy "creation de ses donnees" on public.coach_data for insert to authenticated with check (auth.uid() = user_id);
create policy "modification de ses donnees" on public.coach_data for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "suppression de ses donnees" on public.coach_data for delete to authenticated using (auth.uid() = user_id);
-- Recharge le cache de l'API pour qu'elle voie la table tout de suite.
notify pgrst, 'reload schema';
