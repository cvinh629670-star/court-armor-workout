create extension if not exists pgcrypto with schema extensions;

create table if not exists public.workout_backups (
  code_hash bytea primary key,
  data jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.workout_backups enable row level security;
revoke all on table public.workout_backups from public, anon, authenticated;

create or replace function public.create_workout_backup(p_code text, p_data jsonb)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if p_code is null or p_code !~ '^[A-Fa-f0-9]{32}$' then
    raise exception 'Invalid backup code' using errcode = '22023';
  end if;
  if p_data is null or jsonb_typeof(p_data) <> 'object' or octet_length(p_data::text) > 1048576 then
    raise exception 'Invalid backup data' using errcode = '22023';
  end if;

  insert into public.workout_backups (code_hash, data)
  values (extensions.digest(upper(p_code), 'sha256'), p_data);
end;
$$;

create or replace function public.restore_workout_backup(p_code text)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select data
  from public.workout_backups
  where p_code ~ '^[A-Fa-f0-9]{32}$'
    and code_hash = extensions.digest(upper(p_code), 'sha256');
$$;

create or replace function public.save_workout_backup(p_code text, p_data jsonb)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
begin
  if p_code is null or p_code !~ '^[A-Fa-f0-9]{32}$' then
    raise exception 'Invalid backup code' using errcode = '22023';
  end if;
  if p_data is null or jsonb_typeof(p_data) <> 'object' or octet_length(p_data::text) > 1048576 then
    raise exception 'Invalid backup data' using errcode = '22023';
  end if;

  update public.workout_backups
  set data = p_data, updated_at = now()
  where code_hash = extensions.digest(upper(p_code), 'sha256');

  return found;
end;
$$;

revoke all on function public.create_workout_backup(text, jsonb) from public;
revoke all on function public.restore_workout_backup(text) from public;
revoke all on function public.save_workout_backup(text, jsonb) from public;
grant execute on function public.create_workout_backup(text, jsonb) to anon, authenticated;
grant execute on function public.restore_workout_backup(text) to anon, authenticated;
grant execute on function public.save_workout_backup(text, jsonb) to anon, authenticated;
