-- NOOSPACE V2 SQL (run in Supabase SQL editor)

-- balances table
create table if not exists public.balances (
  id uuid default gen_random_uuid() primary key,
  wallet text not null unique,
  amount bigint default 0,
  updated_at timestamptz default now()
);

-- functions
create or replace function public.add_balance(p_wallet text, p_amount bigint)
returns void language plpgsql as $$
begin
  insert into public.balances(wallet, amount) values (p_wallet, p_amount)
  on conflict (wallet) do update set amount = public.balances.amount + p_amount, updated_at = now();
end;
$$;

create or replace function public.try_spend(p_wallet text, p_amount bigint)
returns boolean language plpgsql as $$
declare
  cur_amount bigint;
begin
  select amount into cur_amount from public.balances where wallet = p_wallet for update;
  if cur_amount is null or cur_amount < p_amount then
    return false;
  end if;
  update public.balances set amount = amount - p_amount, updated_at = now() where wallet = p_wallet;
  return true;
end;
$$;

create or replace function public.clear_balance(p_wallet text)
returns void language sql as $$
  update public.balances set amount = 0, updated_at = now() where wallet = p_wallet;
$$;

-- harvest requests
create table if not exists public.harvest_requests (
  id uuid default gen_random_uuid() primary key,
  wallet text not null,
  amount bigint not null,
  status text default 'pending',
  created_at timestamptz default now()
);
