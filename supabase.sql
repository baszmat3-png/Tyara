-- شغّل هذا في Supabase > SQL Editor مرة واحدة
create table if not exists tay_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table tay_data enable row level security;
create policy "own row select" on tay_data for select using (auth.uid() = user_id);
create policy "own row insert" on tay_data for insert with check (auth.uid() = user_id);
create policy "own row update" on tay_data for update using (auth.uid() = user_id);
