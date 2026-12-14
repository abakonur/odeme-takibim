begin;
create table if not exists public.payment_v6_state (
 user_id uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null check (jsonb_typeof(payload) = 'object'),
 revision bigint not null check (revision > 0)
);
alter table public.payment_v6_state enable row level security;
revoke all on public.payment_v6_state from anon, authenticated;
grant usage on schema public to authenticated;
grant select, insert, update on public.payment_v6_state to authenticated;
drop policy if exists v6_select on public.payment_v6_state;
create policy v6_select on public.payment_v6_state for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists v6_insert on public.payment_v6_state;
create policy v6_insert on public.payment_v6_state for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists v6_update on public.payment_v6_state;
create policy v6_update on public.payment_v6_state for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
commit;
