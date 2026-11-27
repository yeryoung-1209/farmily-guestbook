# Farmily 과일 방명록

스탠바이미(LG StanbyME) 터치스크린에서 관람객이 과일에 그림·글을 남기는 3D 방명록.

- 화면 데이터는 기기 브라우저(IndexedDB)에 바로 저장 → 인터넷이 끊겨도 동작
- `CLOUD` 설정을 채우면 Supabase에 자동 백업 (30초마다 재시도)
- 기기 데이터가 날아가도 다시 접속하면 서버에서 자동 복원

## 파일 구성

| 파일 | 설명 |
|---|---|
| `index.html` | 접속하면 항상 최신 `app.html`을 불러오는 입구 (캐시 문제 방지) |
| `app.html` | 방명록 본체 |
| `version.txt` | 버전 표시. 바꾸면 켜져 있는 스탠바이미가 2분 안에 알아서 새로고침 (그리는 중이면 기다림) |
| `supabase.sql` | 서버 테이블 설정 |

## 주소 옵션

| 주소 | 설명 |
|---|---|
| `.../farmily-guestbook/` | 기본 (배경 #EFEDEA) |
| `.../farmily-guestbook/?bg=FFFFFF` | 배경색 변경 (6자리 색상코드) |
| `?lite=1` / `?lite=0` | TV 모드 강제 켜기/끄기 (스탠바이미에선 자동) |

화면을 터치하면 자동으로 전체화면이 돼요.

떠다니는 과일은 실제 3D로 천천히 360° 회전하고 (손으로 던지면 그 방향으로 더 돌아요), 누르면 크게 떠서 손가락으로 돌려볼 수 있어요.

## 1. Supabase (이미 연결됨: farmily-guestbook 프로젝트, 서울 리전)

아래는 새로 만들 때 참고용.

1. https://supabase.com 가입 → **New project** (리전: Northeast Asia (Seoul))
2. 왼쪽 **SQL Editor** → `supabase.sql` 내용 붙여넣고 **Run**
3. **Project Settings → API** 에서 두 값 복사
   - Project URL (`https://xxxx.supabase.co`)
   - `anon` `public` key
4. `index.html` 에서 `const CLOUD = {` 를 찾아 `url`, `key` 채우기

> anon key는 공개돼도 괜찮게 설정돼 있어요. 테이블 권한이 **추가·읽기만** 가능해서 누가 키를 알아도 지우거나 고칠 수 없어요.

## 2. GitHub Pages 배포

1. GitHub에서 새 repository 생성 (Public)
2. `index.html`, `README.md`, `supabase.sql` 업로드
3. **Settings → Pages → Branch: `main` / `(root)` → Save**
4. 1~2분 뒤 `https://<아이디>.github.io/<repo이름>/` 로 접속

## 3. 스탠바이미 세팅

1. 스탠바이미 **웹 브라우저** 앱으로 위 주소 접속
2. 즐겨찾기(또는 홈 화면에 추가) 해두기
3. 세로 모드로 두고 전체화면

### 관리자 메뉴
화면 **왼쪽 위 모서리를 2.5초 길게 누르기**

| 버튼 | 설명 |
|---|---|
| 서버와 지금 동기화 | 업로드 대기분 올리고, 서버에만 있는 과일 복원 |
| 백업 내보내기 / 불러오기 | `.json` 파일 백업 (서버와 별개의 2차 백업) |
| 테스트용 과일 | 서버에 올라가지 않아요 |
| 휴대폰 알림 테스트 | ntfy 앱에서 토픽 `farmily-gb-tc0klsmy91` 구독 → 테스트 알림 수신. 실제로는 방명록 50·100·150개 달성 시 알림 |
| 방명록 전체 삭제 | 이 기기 화면만 비움. 서버 백업은 남고, 삭제 이전 과일은 다시 복원되지 않아요 |

## 주의

- 주소(도메인)가 바뀌면 기기 저장소도 새로 시작돼요. 서버 백업이 켜져 있으면 자동 복원돼요.
- Supabase 무료 프로젝트는 **7일간 요청이 없으면 일시정지**돼요. 전시 전날 한 번 접속해서 관리자 메뉴의 백업 상태가 ✅ 인지 확인하세요. 정지됐으면 대시보드에서 Restore 누르면 돼요.
- 서버에 쌓인 과일은 Supabase 대시보드 **Table Editor → guestbook** 에서 볼 수 있어요.
