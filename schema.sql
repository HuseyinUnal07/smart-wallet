-- Create budget_goals table
create table if not exists public.budget_goals (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users not null,
  name text not null,
  target_amount decimal(12,2) not null,
  current_amount decimal(12,2) default 0,
  deadline date,
  color text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Create categories table
create table if not exists public.categories (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users not null,
  name text not null,
  budget_limit decimal(12,2) default 0,
  color text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable RLS (Row Level Security)
alter table public.budget_goals enable row level security;
alter table public.categories enable row level security;

-- Create policies
create policy "Users can view their own goals"
  on public.budget_goals for select
  using (auth.uid() = user_id);

create policy "Users can insert their own goals"
  on public.budget_goals for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own goals"
  on public.budget_goals for update
  using (auth.uid() = user_id);

create policy "Users can delete their own goals"
  on public.budget_goals for delete
  using (auth.uid() = user_id);

create policy "Users can view their own categories"
  on public.categories for select
  using (auth.uid() = user_id);

create policy "Users can insert their own categories"
  on public.categories for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own categories"
  on public.categories for update
  using (auth.uid() = user_id);

create policy "Users can delete their own categories"
  on public.categories for delete
  using (auth.uid() = user_id);
