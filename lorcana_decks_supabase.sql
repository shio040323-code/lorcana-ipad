-- ロルカナ デッキ管理用テーブル
-- Supabase Dashboard > SQL Editor で一度だけ実行してください。
create table if not exists public.lorcana_decks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null default '名称未設定デッキ',
  cards jsonb not null default '[]'::jsonb,
  raw_text text not null default '',
  updated_at timestamptz not null default now()
);

alter table public.lorcana_decks enable row level security;

drop policy if exists "Users can read own lorcana decks" on public.lorcana_decks;
create policy "Users can read own lorcana decks"
on public.lorcana_decks for select
using (auth.uid() = user_id);

drop policy if exists "Users can insert own lorcana decks" on public.lorcana_decks;
create policy "Users can insert own lorcana decks"
on public.lorcana_decks for insert
with check (auth.uid() = user_id);

drop policy if exists "Users can update own lorcana decks" on public.lorcana_decks;
create policy "Users can update own lorcana decks"
on public.lorcana_decks for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own lorcana decks" on public.lorcana_decks;
create policy "Users can delete own lorcana decks"
on public.lorcana_decks for delete
using (auth.uid() = user_id);
