-- Tablero de operaciones · la base de datos.
-- Se corre UNA vez: Supabase → SQL Editor → New query → pegar todo esto → Run.
-- Crea las tablas del tablero, del Content OS y del CRM de ventas. Solo las ve y las edita quien entra con
-- usuario y contraseña (Supabase → Authentication → Users → Add user).

create or replace function public.tablero_tabla(t text, ddl text) returns void
language plpgsql set search_path = public as $$
begin
  execute ddl;
  execute format('alter table public.%I enable row level security', t);
  execute format('drop policy if exists todo on public.%I', t);
  execute format('create policy todo on public.%I for all to authenticated using (true) with check (true)', t);
  execute format('revoke all on public.%I from anon', t);
  execute format('grant select, insert, update, delete on public.%I to authenticated', t);
  begin
    execute format('alter publication supabase_realtime add table public.%I', t);
  exception when duplicate_object then null;
  end;
end $$;

-- El tablero: clientas, tareas, procesos y skills (cada fila con su tipo y sus datos)
select public.tablero_tabla('tablero_items', 'create table if not exists public.tablero_items (id text primary key,
  tipo text not null, data jsonb not null default ''{}''::jsonb, created_at timestamptz not null default now())');
select public.tablero_tabla('tablero_config', 'create table if not exists public.tablero_config (id int primary key,
  data jsonb not null default ''{}''::jsonb)');

-- Content OS
select public.tablero_tabla('os_plantilla_items', 'create table if not exists public.os_plantilla_items (id text primary key
  default gen_random_uuid()::text, tipo text not null, data jsonb not null default ''{}''::jsonb,
  created_at timestamptz not null default now())');
select public.tablero_tabla('os_plantilla_config', 'create table if not exists public.os_plantilla_config (id int primary key,
  data jsonb not null default ''{}''::jsonb)');

-- CRM de ventas
select public.tablero_tabla('crm_plantilla_leads', 'create table if not exists public.crm_plantilla_leads (id uuid primary key
  default gen_random_uuid(), fecha text, closer text, setter text, situacion text, cierre jsonb,
  data jsonb not null default ''{}''::jsonb, created_at timestamptz not null default now())');
select public.tablero_tabla('crm_plantilla_pagos', 'create table if not exists public.crm_plantilla_pagos (id uuid primary key
  default gen_random_uuid(), fecha text, producto text, cliente text, tel text, usd numeric default 0,
  colones numeric default 0, closer text, setter text, concepto text, metodo text, notas text,
  created_at timestamptz not null default now())');
select public.tablero_tabla('crm_plantilla_setter_inputs', 'create table if not exists public.crm_plantilla_setter_inputs
  (id uuid primary key default gen_random_uuid(), fecha text, setter text, conv jsonb default ''{}''::jsonb,
  com jsonb default ''{}''::jsonb, llamadas jsonb default ''{}''::jsonb, created_at timestamptz not null default now())');
select public.tablero_tabla('crm_plantilla_cuotas', 'create table if not exists public.crm_plantilla_cuotas (id uuid primary key
  default gen_random_uuid(), programa text, alumno text, monto_total numeric default 0, abonado numeric default 0,
  ultimo_cobro text, siguiente_cobro text, closer text, situacion text, cuota jsonb,
  created_at timestamptz not null default now())');
select public.tablero_tabla('crm_plantilla_pipeline', 'create table if not exists public.crm_plantilla_pipeline (id uuid primary key
  default gen_random_uuid(), fecha text, nombre text, tel text, correo text, etapa text, campana text, anuncio text,
  calificacion text, contactado boolean default false, contactado_at text, intentos numeric default 0, setter text,
  resultado text, notas text, respuestas jsonb default ''{}''::jsonb, created_at timestamptz not null default now())');
select public.tablero_tabla('crm_plantilla_ads', 'create table if not exists public.crm_plantilla_ads (id uuid primary key
  default gen_random_uuid(), fecha text, campana text, conjunto text, anuncio text, gasto numeric default 0,
  impresiones numeric default 0, clicks numeric default 0, lpv numeric default 0, created_at timestamptz not null default now())');
select public.tablero_tabla('crm_plantilla_config', 'create table if not exists public.crm_plantilla_config (id int primary key,
  tipo_cambio numeric default 1, gastos_ads jsonb default ''[]''::jsonb, lb_mins jsonb default ''{}''::jsonb,
  catalogo jsonb default ''{}''::jsonb)');

revoke all on function public.tablero_tabla(text, text) from public, anon, authenticated;
