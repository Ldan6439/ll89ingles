-- Grammarway 1 Academy: Supabase schema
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
returns trigger language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, full_name, email, role, status)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', ''), coalesce(new.email, ''), 'student', 'pending')
  on conflict (id) do nothing;
  return new;
end;
$$;
drop trigger if exists on_auth_user_created_grammarway on auth.users;
create trigger on_auth_user_created_grammarway after insert on auth.users
for each row execute procedure public.create_profile_for_new_user();
revoke all on function public.create_profile_for_new_user() from public, anon, authenticated;

create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

create or replace function private.is_grammarway_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.profiles
    where id = (select auth.uid()) and role = 'admin' and status = 'approved');
$$;
create or replace function private.is_grammarway_approved_student()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (select 1 from public.profiles
    where id = (select auth.uid()) and role = 'student' and status = 'approved');
$$;
revoke all on function private.is_grammarway_admin() from public, anon;
revoke all on function private.is_grammarway_approved_student() from public, anon;
grant execute on function private.is_grammarway_admin() to authenticated;
grant execute on function private.is_grammarway_approved_student() to authenticated;

drop policy if exists "Read own profile or admin reads all" on public.profiles;
create policy "Read own profile or admin reads all" on public.profiles for select to authenticated
using (id = (select auth.uid()) or (select private.is_grammarway_admin()));
drop policy if exists "Admin updates student approvals" on public.profiles;
create policy "Admin updates student approvals" on public.profiles for update to authenticated
using ((select private.is_grammarway_admin())) with check ((select private.is_grammarway_admin()));

drop policy if exists "Students read own progress and admins read all" on public.student_progress;
create policy "Students read own progress and admins read all" on public.student_progress for select to authenticated
using (user_id = (select auth.uid()) or (select private.is_grammarway_admin()));
drop policy if exists "Approved students insert own progress" on public.student_progress;
create policy "Approved students insert own progress" on public.student_progress for insert to authenticated
with check (user_id = (select auth.uid()) and (select private.is_grammarway_approved_student()));
drop policy if exists "Approved students update own progress" on public.student_progress;
create policy "Approved students update own progress" on public.student_progress for update to authenticated
using (user_id = (select auth.uid()) and (select private.is_grammarway_approved_student()))
with check (user_id = (select auth.uid()) and (select private.is_grammarway_approved_student()));

create or replace function public.approve_student(target_user_id uuid)
returns void language plpgsql security invoker set search_path = ''
as $$
begin
  if not (select private.is_grammarway_admin()) then
    raise exception 'Only an approved academy administrator can approve students';
  end if;
  update public.profiles set status = 'approved'
  where id = target_user_id and role = 'student' and status = 'pending';
  if not found then raise exception 'Pending student account was not found'; end if;
end;
$$;
revoke all on function public.approve_student(uuid) from public, anon;
grant execute on function public.approve_student(uuid) to authenticated;

grant select on public.profiles to authenticated;
grant update on public.profiles to authenticated;
grant select, insert, update on public.student_progress to authenticated;

-- After registering and confirming your administrator email, run this once
-- in SQL Editor with your actual email:
-- update public.profiles set role = 'admin', status = 'approved'
-- where lower(email) = lower('YOUR_ADMIN_EMAIL')
--   and id = (select id from auth.users where lower(email) = lower('YOUR_ADMIN_EMAIL'));


-- Assessment history and recovery attempts
create table if not exists public.assessment_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  assessment_key text not null check (assessment_key in ('revision1','revision2','revision3','revision4','final','recovery_revision1','recovery_revision2','recovery_revision3','recovery_revision4','recovery_final')),
  parent_assessment_key text,
  score integer not null check (score >= 0),
  total integer not null check (total > 0 and score <= total),
  passed boolean not null,
  completed_at timestamptz not null default now()
);
create index if not exists assessment_results_user_completed_idx on public.assessment_results (user_id, completed_at desc);
create index if not exists assessment_results_key_idx on public.assessment_results (assessment_key, completed_at desc);
alter table public.assessment_results enable row level security;
drop policy if exists "Students read own assessment results and admins read all" on public.assessment_results;
create policy "Students read own assessment results and admins read all" on public.assessment_results for select to authenticated
using (user_id = (select auth.uid()) or (select private.is_grammarway_admin()));
drop policy if exists "Approved students insert own assessment results" on public.assessment_results;
create policy "Approved students insert own assessment results" on public.assessment_results for insert to authenticated
with check (user_id = (select auth.uid()) and (select private.is_grammarway_approved_student()));
grant select, insert on public.assessment_results to authenticated;
