-- Room Quest v0.21: what is inside the shared rooms (sinks, toilet, shower, trash can...), kept in the cloud for the whole house.
-- One row per shared room. Everyone in the household can read and save it; the app decides who may move what
-- (things marked "mine" can only be moved by their owner) and merges two people's saves together.
create table public.household_fixtures (
  household_id uuid not null references public.households(id) on delete cascade,
  room_id text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by uuid default auth.uid() references auth.users(id),
  primary key (household_id, room_id)
);

alter table public.household_fixtures enable row level security;

create policy "members see shared room contents" on public.household_fixtures for select using (public.is_member(household_id));
create policy "members add shared room contents" on public.household_fixtures for insert with check (public.is_member(household_id));
create policy "members update shared room contents" on public.household_fixtures for update using (public.is_member(household_id));

grant select, insert, update on public.household_fixtures to authenticated;
