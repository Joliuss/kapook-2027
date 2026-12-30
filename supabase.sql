-- กระปุก 2027: ตารางเก็บข้อมูล (วางใน Supabase > SQL Editor แล้วกด Run ครั้งเดียว)
create table if not exists public.kp_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.kp_state enable row level security;

-- ให้แต่ละคนอ่าน/เขียนได้เฉพาะข้อมูลของตัวเอง
drop policy if exists "own rows" on public.kp_state;
create policy "own rows" on public.kp_state
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
