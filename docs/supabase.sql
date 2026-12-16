-- Darts: yhteinen porukka Supabaseen.
-- Aja koko tiedosto kerran: Supabase -> SQL Editor -> New query -> liitä -> Run.
-- Vaihda alla oleva liittymiskoodi (VAIHDA-TAMA-KOODI) omaksesi ennen ajamista.

create table if not exists public.members (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  joined_at timestamptz not null default now()
);

create table if not exists public.players (
  id text primary key,
  name text not null,
  bot int not null default 0,
  created_by uuid default auth.uid() references auth.users on delete set null,
  created_at timestamptz not null default now()
);

create table if not exists public.games (
  id text primary key,
  ts bigint not null,
  data jsonb not null,
  created_by uuid default auth.uid() references auth.users on delete set null,
  created_at timestamptz not null default now()
);

-- Liittymiskoodi säilytetään skeemassa, jota sovellus ei näe.
create schema if not exists private;
create table if not exists private.settings (k text primary key, v text not null);
insert into private.settings (k, v) values ('join_code', 'VAIHDA-TAMA-KOODI')
  on conflict (k) do update set v = excluded.v;

create or replace function public.is_member() returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.members where user_id = auth.uid());
$$;

create or replace function public.join_group(code text) returns boolean
language plpgsql security definer set search_path = '' as $$
begin
  if auth.uid() is null then return false; end if;
  if upper(trim(code)) = (select upper(v) from private.settings where k = 'join_code') then
    insert into public.members (user_id) values (auth.uid()) on conflict do nothing;
    return true;
  end if;
  return false;
end $$;

revoke all on function public.join_group(text) from public, anon;
grant execute on function public.join_group(text) to authenticated;
grant execute on function public.is_member() to authenticated;

alter table public.members enable row level security;
alter table public.players enable row level security;
alter table public.games   enable row level security;

drop policy if exists "members read" on public.members;
create policy "members read" on public.members for select to authenticated using (public.is_member());

-- Porukan jäsenet näkevät kaikki pelaajat ja pelit, mutta muokkaavat ja poistavat vain omiaan.
drop policy if exists "players read" on public.players;
drop policy if exists "players add" on public.players;
drop policy if exists "players edit" on public.players;
drop policy if exists "players delete" on public.players;
create policy "players read"   on public.players for select to authenticated using (public.is_member());
create policy "players add"    on public.players for insert to authenticated with check (public.is_member() and created_by = auth.uid());
create policy "players edit"   on public.players for update to authenticated using (created_by = auth.uid()) with check (created_by = auth.uid());
create policy "players delete" on public.players for delete to authenticated using (created_by = auth.uid());

drop policy if exists "games read" on public.games;
drop policy if exists "games add" on public.games;
drop policy if exists "games edit" on public.games;
drop policy if exists "games delete" on public.games;
create policy "games read"   on public.games for select to authenticated using (public.is_member());
create policy "games add"    on public.games for insert to authenticated with check (public.is_member() and created_by = auth.uid());
create policy "games edit"   on public.games for update to authenticated using (created_by = auth.uid()) with check (created_by = auth.uid());
create policy "games delete" on public.games for delete to authenticated using (created_by = auth.uid());

create index if not exists games_ts on public.games (ts desc);

-- Taulujen käyttöoikeudet kirjautuneille (rivitason säännöt yllä rajaavat, mitä kukin näkee ja muokkaa).
grant usage on schema public to authenticated;
grant select on public.members to authenticated;
grant select, insert, update, delete on public.players to authenticated;
grant select, insert, update, delete on public.games to authenticated;

-- Kaikki porukan jäsenet voivat muuttaa pelaajien nimiä.
drop policy if exists "players edit" on public.players;
create policy "players edit" on public.players for update to authenticated using (public.is_member()) with check (public.is_member());
