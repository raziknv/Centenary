-- Run once in Supabase: SQL Editor > New query > paste > Run
-- FIRST change incharge@example.com (near the bottom) to the in-charge's email, in small letters.

create table public.cent_registrations (
  id bigint generated always as identity primary key,
  membership_no text not null unique check (length(trim(membership_no)) between 1 and 30),
  name text not null check (length(trim(name)) between 1 and 100),
  arrival_date date not null,
  accommodation_required boolean not null,
  accommodation_from date,
  created_at timestamptz not null default now(),
  constraint accommodation_date_rule check (
    (accommodation_required and accommodation_from is not null and accommodation_from >= arrival_date)
    or (not accommodation_required and accommodation_from is null)
  )
);

alter table public.cent_registrations enable row level security;

revoke all on public.cent_registrations from anon, authenticated;
grant insert (membership_no, name, arrival_date, accommodation_required, accommodation_from)
  on public.cent_registrations to anon, authenticated;
grant select on public.cent_registrations to authenticated;

-- Anyone with the form link can register
create policy "public can register"
  on public.cent_registrations for insert
  to anon, authenticated
  with check (true);

-- Only the in-charge can read the list
create policy "incharge can read"
  on public.cent_registrations for select
  to authenticated
  using ((auth.jwt() ->> 'email') in ('incharge@example.com'));
