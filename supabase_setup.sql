-- Supabase SQL Editor: futtasd le ezt a teljes fájlt.
create table if not exists public.replies (
  id bigint generated always as identity primary key,
  answer text not null,
  feelings text not null,
  created_at timestamptz not null default now()
);

alter table public.replies enable row level security;

-- A látogatók új választ küldhetnek, de nem olvashatják/módosíthatják/törölhetik a rekordokat.
grant insert on table public.replies to anon;
grant usage, select on sequence public.replies_id_seq to anon;

drop policy if exists "Allow anonymous reply submissions" on public.replies;
create policy "Allow anonymous reply submissions"
on public.replies
for insert
to anon
with check (
  char_length(answer) between 1 and 200
  and char_length(feelings) between 1 and 4000
);
