-- 신화 블록 기록 백업 (복구 코드로 다른 기기에서 불러오기) — Supabase travel-station 프로젝트에 적용
create table public.myth_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  code text not null unique,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create table public.myth_restore_tries (user_id uuid not null, at timestamptz not null default now());
create index myth_restore_tries_idx on public.myth_restore_tries (user_id, at desc);
alter table public.myth_saves enable row level security;
alter table public.myth_restore_tries enable row level security;
revoke all on public.myth_saves, public.myth_restore_tries from anon, authenticated;
alter table public.myth_scores drop constraint myth_scores_user_id_fkey;
alter table public.myth_scores add constraint myth_scores_user_id_fkey foreign key (user_id) references public.myth_players(user_id) on delete cascade on update cascade;
-- (함수 myth_new_code / myth_backup / myth_restore / myth_delete_me 는 대화 기록의 마이그레이션 참고)
