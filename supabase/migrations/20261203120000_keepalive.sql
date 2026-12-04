-- Latido diario: una consulta mínima para que Supabase Free no pause el proyecto
-- por inactividad. No lee ni escribe datos de usuarios.
create function public.keepalive()
returns timestamptz language sql stable security invoker set search_path = ''
as $$
  select now()
$$;

revoke execute on function public.keepalive() from public;
grant execute on function public.keepalive() to anon, authenticated;
