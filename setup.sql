create table if not exists public.yada_data (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null);
alter table public.yada_data enable row level security;
drop policy if exists "Own data only" on public.yada_data;
create policy "Own data only" on public.yada_data for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.yada_data to authenticated;