-- Supabase SQL Editor'da çalıştırın.
create table if not exists public.payment_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  amount numeric(14,2) not null check (amount >= 0),
  remaining numeric(14,2) not null check (remaining >= 0),
  monthly numeric(14,2) not null check (monthly > 0),
  method text not null,
  bank text,
  start_date date not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.payment_items enable row level security;
create policy "Users can read own payment items" on public.payment_items
  for select using (auth.uid() = user_id);
create policy "Users can insert own payment items" on public.payment_items
  for insert with check (auth.uid() = user_id);
create policy "Users can update own payment items" on public.payment_items
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users can delete own payment items" on public.payment_items
  for delete using (auth.uid() = user_id);

-- Oturum açmış kullanıcının kimliğini yeni satıra otomatik ata.
alter table public.payment_items alter column user_id set default auth.uid();
