create table fittrack_private.owners(user_id uuid primary key references auth.users(id));
alter table fittrack_private.owners enable row level security;
revoke all on fittrack_private.owners from public,anon,authenticated;
create table fittrack_private.owner_audit(id bigint generated always as identity primary key,actor uuid not null,action text not null,license_id uuid,created_at timestamptz not null default now());
alter table fittrack_private.owner_audit enable row level security;
revoke all on fittrack_private.owner_audit from public,anon,authenticated;
create function fittrack_private.owner_access(p_action text,p_kind text default null,p_note text default null,p_id uuid default null)
returns jsonb language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
 if not exists(select 1 from fittrack_private.owners o join auth.users u on u.id=o.user_id where o.user_id=auth.uid() and u.email_confirmed_at is not null) then
  if p_action='status' then return jsonb_build_object('owner',false); end if;
  raise exception 'Owner access required' using errcode='42501';
 end if;
 if p_action='status' then return jsonb_build_object('owner',true); end if;
 if p_action='list' then
  select coalesce(jsonb_agg(to_jsonb(l)),'[]'::jsonb) into result from (select id,kind,issued_at,claimed_at,claimed_by,revoked_at,note from fittrack_private.licenses order by issued_at desc limit 500) l;
  return result;
 elsif p_action='issue' then
  if length(coalesce(p_note,''))>200 then raise exception 'Note is too long'; end if;
  result:=fittrack_private.issue_license(p_kind,coalesce(p_note,''));
  insert into fittrack_private.owner_audit(actor,action,license_id) values(auth.uid(),'issue',(result->>'id')::uuid);
  return result;
 elsif p_action='revoke' then
  update fittrack_private.licenses set revoked_at=now() where id=p_id and revoked_at is null;
  if not found then raise exception 'License unavailable or already revoked'; end if;
  insert into fittrack_private.owner_audit(actor,action,license_id) values(auth.uid(),'revoke',p_id);
  return jsonb_build_object('revoked',true);
 end if;
 raise exception 'Unknown owner action';
end $$;
revoke all on function fittrack_private.owner_access(text,text,text,uuid) from public,anon;
grant execute on function fittrack_private.owner_access(text,text,text,uuid) to authenticated;
create function public.fittrack_owner(p_action text,p_kind text default null,p_note text default null,p_id uuid default null)
returns jsonb language sql security invoker set search_path='' as $$ select fittrack_private.owner_access(p_action,p_kind,p_note,p_id); $$;
revoke all on function public.fittrack_owner(text,text,text,uuid) from public,anon;
grant execute on function public.fittrack_owner(text,text,text,uuid) to authenticated;
