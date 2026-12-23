-- À exécuter dans Supabase > SQL Editor.
create table if not exists public.mail_aliases (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  local_part text not null check (local_part ~ '^[a-z0-9._-]{1,32}$'),
  domain text not null default 'sowiks.mail' check (domain = 'sowiks.mail'),
  created_at timestamptz not null default now(),
  unique(domain, local_part)
);
alter table public.mail_aliases enable row level security;
drop policy if exists "owner reads own aliases" on public.mail_aliases;
drop policy if exists "owner inserts own aliases" on public.mail_aliases;
drop policy if exists "owner deletes own aliases" on public.mail_aliases;
create policy "owner reads own aliases" on public.mail_aliases for select to authenticated using (auth.uid() = owner_id);
create policy "owner inserts own aliases" on public.mail_aliases for insert to authenticated with check (auth.uid() = owner_id);
create policy "owner deletes own aliases" on public.mail_aliases for delete to authenticated using (auth.uid() = owner_id);
grant select, insert, delete on public.mail_aliases to authenticated;
revoke all on public.mail_aliases from anon;

create or replace function public.limit_mail_aliases()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if (select count(*) from public.mail_aliases where owner_id = new.owner_id) >= 30 then
    raise exception 'Limite de 30 adresses atteinte';
  end if;
  return new;
end; $$;
drop trigger if exists mail_aliases_limit on public.mail_aliases;
create trigger mail_aliases_limit before insert on public.mail_aliases
for each row execute function public.limit_mail_aliases();

-- Dans Supabase > Authentication > Sign In / Providers :
-- désactive les inscriptions publiques. Crée ton compte manuellement depuis le dashboard.
