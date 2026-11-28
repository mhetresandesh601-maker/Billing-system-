-- Run once in Supabase > SQL Editor
create table if not exists products(id text primary key, name text not null, price numeric not null, unit text not null);
create table if not exists bills(id text primary key, date timestamptz not null default now(), items text, total numeric not null, mode text);
alter table products enable row level security;
alter table bills enable row level security;
create policy "store access" on products for all to anon using (true) with check (true);
create policy "store access" on bills for all to anon using (true) with check (true);
