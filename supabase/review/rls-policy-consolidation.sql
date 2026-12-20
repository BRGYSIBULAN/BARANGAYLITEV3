-- REVIEW ONLY: exercise in a staging database with the production schema.
-- No data changes. Deliberately rolls back; this is not an applied migration.
-- Keep the public and staff predicates equivalent to the existing policies.
-- Stop if the inspected policy set has drifted. Do not use this as a blind migration.
begin;
set local lock_timeout = '2s';
set local statement_timeout = '30s';

do $guard$
begin
  if (select count(*) from pg_policies where schemaname='public' and tablename='announcements') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='announcements' and policyname='public_read_announcements' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_published = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='announcements' and policyname='staff_manage_announcements' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: announcements'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='directory_entries') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='directory_entries' and policyname='public_read_directory' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_active = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='directory_entries' and policyname='staff_manage_directory' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: directory_entries'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='disclosures') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='disclosures' and policyname='public_read_disclosures' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_published = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='disclosures' and policyname='staff_manage_disclosures' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: disclosures'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='forms') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='forms' and policyname='public_read_forms' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_published = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='forms' and policyname='staff_manage_forms' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: forms'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='gallery_items') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='gallery_items' and policyname='public_read_gallery' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_published = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='gallery_items' and policyname='staff_manage_gallery' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: gallery_items'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='officials') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='officials' and policyname='public_read_officials' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_active = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='officials' and policyname='staff_manage_officials' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: officials'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='pages') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='pages' and policyname='public_read_pages' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_published = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='pages' and policyname='staff_manage_pages' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: pages'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='services') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='services' and policyname='public_read_services' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{anon,authenticated}' and qual='(is_active = true)' and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='services' and policyname='staff_manage_services' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: services'; end if;
  if (select count(*) from pg_policies where schemaname='public' and tablename='profiles') <> 2
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='profiles' and policyname='staff_read_profiles' and permissive='PERMISSIVE' and cmd='SELECT' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role, 'editor'::app_role])$expr$ and with_check is null)
     or not exists (select 1 from pg_policies where schemaname='public' and tablename='profiles' and policyname='admin_manage_profiles' and permissive='PERMISSIVE' and cmd='ALL' and roles::text='{authenticated}' and replace(qual,'public.app_role','app_role')=$expr$private.current_user_has_role(ARRAY['admin'::app_role])$expr$ and qual=with_check)
  then raise exception 'Policy drift: profiles'; end if;
end
$guard$;

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_announcements on public.announcements to anon;
drop policy staff_manage_announcements on public.announcements;
create policy signed_in_read_announcements on public.announcements for select to authenticated
  using (is_published = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_announcements on public.announcements for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_announcements on public.announcements for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_announcements on public.announcements for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_directory on public.directory_entries to anon;
drop policy staff_manage_directory on public.directory_entries;
create policy signed_in_read_directory_entries on public.directory_entries for select to authenticated
  using (is_active = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_directory_entries on public.directory_entries for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_directory_entries on public.directory_entries for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_directory_entries on public.directory_entries for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_disclosures on public.disclosures to anon;
drop policy staff_manage_disclosures on public.disclosures;
create policy signed_in_read_disclosures on public.disclosures for select to authenticated
  using (is_published = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_disclosures on public.disclosures for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_disclosures on public.disclosures for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_disclosures on public.disclosures for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_forms on public.forms to anon;
drop policy staff_manage_forms on public.forms;
create policy signed_in_read_forms on public.forms for select to authenticated
  using (is_published = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_forms on public.forms for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_forms on public.forms for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_forms on public.forms for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_gallery on public.gallery_items to anon;
drop policy staff_manage_gallery on public.gallery_items;
create policy signed_in_read_gallery_items on public.gallery_items for select to authenticated
  using (is_published = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_gallery_items on public.gallery_items for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_gallery_items on public.gallery_items for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_gallery_items on public.gallery_items for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_officials on public.officials to anon;
drop policy staff_manage_officials on public.officials;
create policy signed_in_read_officials on public.officials for select to authenticated
  using (is_active = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_officials on public.officials for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_officials on public.officials for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_officials on public.officials for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_pages on public.pages to anon;
drop policy staff_manage_pages on public.pages;
create policy signed_in_read_pages on public.pages for select to authenticated
  using (is_published = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_pages on public.pages for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_pages on public.pages for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_pages on public.pages for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Keep published/active records readable by all visitors, and full access for active staff.
alter policy public_read_services on public.services to anon;
drop policy staff_manage_services on public.services;
create policy signed_in_read_services on public.services for select to authenticated
  using (is_active = true or (select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_insert_services on public.services for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_update_services on public.services for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));
create policy staff_delete_services on public.services for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role, 'editor'::public.app_role])));

-- Staff already have SELECT via staff_read_profiles. Preserve admin-only writes.
drop policy admin_manage_profiles on public.profiles;
create policy admin_insert_profiles on public.profiles for insert to authenticated
  with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role])));
create policy admin_update_profiles on public.profiles for update to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role]))) with check ((select private.current_user_has_role(ARRAY['admin'::public.app_role])));
create policy admin_delete_profiles on public.profiles for delete to authenticated
  using ((select private.current_user_has_role(ARRAY['admin'::public.app_role])));

-- Validate that every affected table still has RLS and precisely one SELECT
-- policy applicable to each relevant database role.
do $verify$
declare t text;
begin
  foreach t in array ARRAY['announcements', 'directory_entries', 'disclosures', 'forms', 'gallery_items', 'officials', 'pages', 'services','profiles'] loop
    if not exists (select 1 from pg_class c join pg_namespace n on n.oid=c.relnamespace
      where n.nspname='public' and c.relname=t and c.relrowsecurity) then
      raise exception 'RLS missing: %', t;
    end if;
    if (select count(*) from pg_policies where schemaname='public' and tablename=t and cmd in ('SELECT','ALL') and ('authenticated'=any(roles) or 'public'=any(roles))) <> 1 then
      raise exception 'Authenticated SELECT policy count mismatch: %', t;
    end if;
    if (select count(*) from pg_policies where schemaname='public' and tablename=t and cmd in ('SELECT','ALL') and ('anon'=any(roles) or 'public'=any(roles))) <> (case when t='profiles' then 0 else 1 end) then
      raise exception 'Anonymous SELECT policy count mismatch: %', t;
    end if;
  end loop;
end
$verify$;

-- Required before promotion: compare visibility and CRUD with synthetic
-- anonymous, signed-in non-staff, inactive staff, active editor and admin
-- accounts in staging; run existing regression suite and database advisors.
rollback;
