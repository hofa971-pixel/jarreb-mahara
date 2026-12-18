-- User-owned challenge progress for Jarreb Mahara.
create table if not exists public.challenge_progress (
  user_id uuid not null references auth.users (id) on delete cascade,
  challenge_id text not null check (char_length(challenge_id) between 1 and 120),
  answers jsonb not null default '{}'::jsonb,
  completed boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, challenge_id)
);

alter table public.challenge_progress enable row level security;
grant select, insert, update, delete on public.challenge_progress to authenticated;

create policy "Users read their own challenge progress"
  on public.challenge_progress for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users add their own challenge progress"
  on public.challenge_progress for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Users update their own challenge progress"
  on public.challenge_progress for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users delete their own challenge progress"
  on public.challenge_progress for delete to authenticated
  using ((select auth.uid()) = user_id);
