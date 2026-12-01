-- Run in a fresh project. Create your user in Authentication > Users first.
create table public.ninmod_owners (id uuid primary key references auth.users(id) on delete cascade);
alter table public.ninmod_owners enable row level security;
-- Replace UUID below with your own Auth user UUID, then uncomment and run:
-- insert into public.ninmod_owners values ('YOUR-USER-UUID');
create function public.ninmod_allowed() returns boolean language sql stable security definer set search_path = '' as $$ select exists(select 1 from public.ninmod_owners where id=auth.uid()) $$;
revoke all on function public.ninmod_allowed() from public;
grant execute on function public.ninmod_allowed() to authenticated;
create table public.ninmod_records (
 id uuid primary key default gen_random_uuid(), owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
 workspace text not null check(workspace in ('NA/OCE','EU','Portal Room')), kind text not null check(kind in ('case','observation','member','settings')),
 data jsonb not null default '{}', created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index ninmod_lookup on public.ninmod_records(owner,workspace,kind);
create index ninmod_member on public.ninmod_records ((data->>'member'));
alter table public.ninmod_records enable row level security;
create policy own_records on public.ninmod_records for all to authenticated using(owner=auth.uid() and public.ninmod_allowed()) with check(owner=auth.uid() and public.ninmod_allowed());
grant select,insert,update,delete on public.ninmod_records to authenticated;
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('ninmod-evidence','ninmod-evidence',false,10485760,array['image/png','image/jpeg','image/webp','image/gif']) on conflict(id) do nothing;
create policy own_evidence on storage.objects for all to authenticated using(bucket_id='ninmod-evidence' and (storage.foldername(name))[1]=auth.uid()::text and public.ninmod_allowed()) with check(bucket_id='ninmod-evidence' and (storage.foldername(name))[1]=auth.uid()::text and public.ninmod_allowed());
create unique index ninmod_one_settings on public.ninmod_records(owner,workspace) where kind='settings';
create unique index ninmod_one_member on public.ninmod_records(owner,workspace,(data->>'member')) where kind='member';
