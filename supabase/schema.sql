-- Grammarway 1 Academy: Supabase schema
-- Run this entire file in Supabase SQL Editor for a new project.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  email text not null default '',
  role text not null default 'student' check (role in ('student','admin')),
  status text not null default 'pending' check (status in ('pending','approved','suspended')),
  created_at timestamptz not null default now()
);

create table if not exists public.student_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  unit_index integer not null check (unit_index between 0 and 19),
  completed_at timestamptz not null default now(),
  primary key (user_id, unit_index)
);

alter table public.profiles enable row level security;
alter table public.student_progress enable row level security;

create or replace function public.create_profile_for_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, full_name, email, role, status)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    coalesce(new.email, ''),
    'student',
    'pending'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created_grammarway on auth.users;
create trigger on_auth_user_created_grammarway
after insert on auth.users
for each row execute procedure public.create_profile_for_new_user();

create or replace function public.is_grammarway_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid())
      and role = 'admin'
      and status = 'approved'
  );
$$;

create or replace function public.is_grammarway_approved_student()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid())
      and role = 'student'
      and status = 'approved'
  );
$$;

drop policy if exists "Read own profile or admin reads all" on public.profiles;
create policy "Read own profile or admin reads all"
on public.profiles for select to authenticated
using (id = (select auth.uid()) or (select public.is_grammarway_admin()));

drop policy if exists "Students read own progress and admins read all" on public.student_progress;
create policy "Students read own progress and admins read all"
on public.student_progress for select to authenticated
using (user_id = (select auth.uid()) or (select public.is_grammarway_admin()));

drop policy if exists "Approved students insert own progress" on public.student_progress;
create policy "Approved students insert own progress"
on public.student_progress for insert to authenticated
with check (
  user_id = (select auth.uid())
  and (select public.is_grammarway_approved_student())
);

drop policy if exists "Approved students update own progress" on public.student_progress;
create policy "Approved students update own progress"
on public.student_progress for update to authenticated
using (
  user_id = (select auth.uid())
  and (select public.is_grammarway_approved_student())
)
with check (
  user_id = (select auth.uid())
  and (select public.is_grammarway_approved_student())
);

create or replace function public.approve_student(target_user_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not (select public.is_grammarway_admin()) then
    raise exception 'Only an approved academy administrator can approve students';
  end if;

  update public.profiles
  set status = 'approved'
  where id = target_user_id
    and role = 'student'
    and status = 'pending';

  if not found then
    raise exception 'Pending student account was not found';
  end if;
end;
$$;

revoke all on function public.approve_student(uuid) from public;
grant execute on function public.approve_student(uuid) to authenticated;
grant select on public.profiles to authenticated;
grant select, insert, update on public.student_progress to authenticated;

-- IMPORTANT: after creating your own account and confirming its email,
-- replace the address below with your exact administrator email and run
-- this statement ONCE in the SQL Editor. Never expose service_role keys.
-- update public.profiles
-- set role = 'admin', status = 'approved'
-- where lower(email) = lower('YOUR_ADMIN_EMAIL')
--   and id = (select id from auth.users where lower(email) = lower('YOUR_ADMIN_EMAIL'));
