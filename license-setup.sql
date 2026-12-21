-- Applied and transactionally tested on dedicated FitTrack project dyipfnatjippdcsbolox.
-- Do not expose fittrack_private through the Data API.
begin;
create extension if not exists pgcrypto with schema extensions;
create schema if not exists fittrack_private;
revoke all on schema fittrack_private from public, anon;
grant usage on schema fittrack_private to authenticated, service_role;

create table fittrack_private.licenses (
 id uuid primary key default gen_random_uuid(),
 code_hash text not null unique,
 kind text not null check (kind in ('tester','paid_lifetime')),
 issued_at timestamptz not null default now(),
 claimed_by uuid references auth.users(id),
 claimed_at timestamptz,
 revoked_at timestamptz,
 note text not null default ''
);
create index on fittrack_private.licenses(claimed_by);
create table fittrack_private.claim_limits (
 user_id uuid primary key references auth.users(id) on delete cascade,
 window_start timestamptz not null,
 attempts integer not null
);
alter table fittrack_private.licenses enable row level security;
alter table fittrack_private.claim_limits enable row level security;
revoke all on all tables in schema fittrack_private from public, anon, authenticated;
grant all on all tables in schema fittrack_private to service_role;

-- Owner issuance. Callable only with server credentials, never a browser key.
create function fittrack_private.issue_license(p_kind text,p_note text default '')
returns jsonb language plpgsql security definer set search_path='' as $$
declare v_code text; v_id uuid;
begin
 if p_kind not in ('tester','paid_lifetime') then raise exception 'Invalid license kind'; end if;
 v_code := upper(encode(extensions.gen_random_bytes(16),'hex'));
 insert into fittrack_private.licenses(code_hash,kind,note)
 values(encode(extensions.digest(v_code,'sha256'),'hex'),p_kind,p_note) returning id into v_id;
 return jsonb_build_object('id',v_id,'code','FT-'||v_code,'kind',p_kind);
end $$;
revoke all on function fittrack_private.issue_license(text,text) from public,anon,authenticated;
grant execute on function fittrack_private.issue_license(text,text) to service_role;

create function fittrack_private.access_status()
returns jsonb language sql security definer set search_path='' as $$
 select jsonb_build_object('active',auth.uid() is not null and exists(
  select 1 from fittrack_private.licenses where claimed_by=auth.uid() and revoked_at is null
  and exists(select 1 from auth.users where id=auth.uid() and email_confirmed_at is not null)
 ));
$$;
revoke all on function fittrack_private.access_status() from public,anon;
grant execute on function fittrack_private.access_status() to authenticated;

create function fittrack_private.redeem_license(p_code text)
returns jsonb language plpgsql security definer set search_path='' as $$
declare v_uid uuid:=auth.uid(); v_attempts integer; v_code text; v_license fittrack_private.licenses;
begin
 if v_uid is null or not exists(select 1 from auth.users where id=v_uid and email_confirmed_at is not null)
 then return jsonb_build_object('active',false,'message','Sign in with a verified email first.'); end if;
 -- An atomic per-account limit persists even after a failed claim. The API must
 -- additionally enforce IP limits; this does not replace edge-level abuse protection.
 insert into fittrack_private.claim_limits(user_id,window_start,attempts) values(v_uid,now(),1)
 on conflict(user_id) do update set
  attempts=case when fittrack_private.claim_limits.window_start<now()-interval '15 minutes' then 1 else fittrack_private.claim_limits.attempts+1 end,
  window_start=case when fittrack_private.claim_limits.window_start<now()-interval '15 minutes' then now() else fittrack_private.claim_limits.window_start end
 returning attempts into v_attempts;
 if v_attempts>10 then return jsonb_build_object('active',false,'message','Too many attempts. Wait 15 minutes and try again.'); end if;
 v_code:=upper(trim(p_code));
 if v_code !~ '^FT-[A-F0-9]{32}$' then return jsonb_build_object('active',false,'message','This code cannot be activated.'); end if;
 select * into v_license from fittrack_private.licenses
 where code_hash=encode(extensions.digest(substring(v_code from 4),'sha256'),'hex') for update;
 if not found or v_license.revoked_at is not null or (v_license.claimed_by is not null and v_license.claimed_by<>v_uid)
 then return jsonb_build_object('active',false,'message','This code cannot be activated.'); end if;
 update fittrack_private.licenses set claimed_by=v_uid,claimed_at=coalesce(claimed_at,now()) where id=v_license.id;
 return jsonb_build_object('active',true,'kind',v_license.kind);
end $$;
revoke all on function fittrack_private.redeem_license(text) from public,anon;
grant execute on function fittrack_private.redeem_license(text) to authenticated;

-- Public wrappers are invokers, not privileged functions. They expose no tables.
create function public.fittrack_access_status() returns jsonb language sql security invoker set search_path=''
as $$ select fittrack_private.access_status(); $$;
create function public.fittrack_redeem_license(p_code text) returns jsonb language sql security invoker set search_path=''
as $$ select fittrack_private.redeem_license(p_code); $$;
revoke all on function public.fittrack_access_status() from public,anon;
revoke all on function public.fittrack_redeem_license(text) from public,anon;
grant execute on function public.fittrack_access_status(),public.fittrack_redeem_license(text) to authenticated;
commit;

-- Owner action via SQL editor / trusted server only:
-- select fittrack_private.issue_license('tester','Family test');
-- select fittrack_private.issue_license('paid_lifetime','Payment verified manually');
-- Revoke using the returned license id, never customer-supplied payment metadata:
-- update fittrack_private.licenses set revoked_at=now() where id='LICENSE_UUID';
