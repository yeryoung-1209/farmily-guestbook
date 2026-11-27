-- Farmily 방명록 서버 백업용 테이블
-- Supabase 대시보드 > SQL Editor 에 붙여넣고 Run 하세요.

create table if not exists public.guestbook (
  id         text primary key,
  fruit      text not null,
  created    bigint not null,          -- 기기에서 작성한 시각(ms)
  img        text not null,            -- 과일 이미지(data URL)
  inserted_at timestamptz not null default now(),
  ink        text,                     -- 과일 표면 그림 레이어(360° 회전용)
  face       jsonb                     -- 그림이 있는 방향 {u, v}
);
-- 이미 테이블이 있으면:
alter table public.guestbook add column if not exists ink text, add column if not exists face jsonb;

alter table public.guestbook enable row level security;

-- Data API 자동 권한이 꺼진 프로젝트용: anon 에 추가·읽기 권한만 부여
grant usage on schema public to anon;
grant select, insert on public.guestbook to anon;

-- 전시 기기(anon key)는 "추가"와 "읽기"만 가능. 수정·삭제는 불가 → 실수로 지워질 일 없음
drop policy if exists "guestbook insert" on public.guestbook;
drop policy if exists "guestbook select" on public.guestbook;
create policy "guestbook insert" on public.guestbook for insert to anon with check (length(img) < 2000000);
create policy "guestbook select" on public.guestbook for select to anon using (true);
