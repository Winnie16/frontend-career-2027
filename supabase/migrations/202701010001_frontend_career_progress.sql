-- Frontend Career 2027: per-user progress state.
-- Run this once in the Supabase SQL Editor for the project you want to reuse.
create table if not exists public.frontend_career_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.frontend_career_progress enable row level security;

drop policy if exists "Users can read own frontend career progress" on public.frontend_career_progress;
create policy "Users can read own frontend career progress"
  on public.frontend_career_progress for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own frontend career progress" on public.frontend_career_progress;
create policy "Users can insert own frontend career progress"
  on public.frontend_career_progress for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own frontend career progress" on public.frontend_career_progress;
create policy "Users can update own frontend career progress"
  on public.frontend_career_progress for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.frontend_career_progress to authenticated;
revoke all on public.frontend_career_progress from anon;
