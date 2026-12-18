# 💌 모바일 돌초대장 예시 템플릿

**백설 사진공방 × 호지** 협업용 링크형 모바일 초대장 샘플입니다.
`data.js`의 값만 바꾸면 **새 초대장 링크**가 바로 만들어지는 구조입니다.

> ⚠️ 이 폴더의 이름·사진·장소·주소·계좌는 **전부 가상 샘플**입니다.
> 실제 가족·고객 사진은 초상권·개인정보 동의를 확인한 뒤에만 사용하세요.

---

## 1. 폴더 구조

```
invite-sample/
├── index.html        초대장 화면 (HTML/CSS/JS 한 파일)
├── data.js           ★ 초대장 내용 전부 (이름·일시·장소·사진·계좌·인사말)
├── images/           사진 (hero.jpg + gallery-1~3.jpg)
├── deploy.sh         GitHub Pages 배포용 스크립트
└── README.md
```

## 2. 새 초대장 만드는 법 (3분)

1. 이 폴더를 복사해 새 폴더를 만든다. (예: `invite-hayul`, `invite-2027-03-birthday`)
2. `data.js`만 열어 아래 항목을 실제 내용으로 바꾼다.
3. `images/`에 사진을 넣고 `data.js`의 경로(`images/…`)를 맞춘다.
   - 히어로는 세로 3:4(예: 864×1152), 갤러리는 정사각(예: 900×900) 권장
   - 파일당 150KB 안팎이면 모바일에서 빠릅니다.
4. 새 GitHub 저장소에 올리고 GitHub Pages를 켜면 링크 완성.
   (`bash deploy.sh 새-저장소이름` — 아래 5번 참고)

### `data.js` 항목 설명

| 항목 | 설명 | 샘플 값 |
|---|---|---|
| `baby.name` | 히어로에 크게 나오는 이름 | `하율` |
| `baby.fullName` | 전체 이름 (문서 제목·푸터) | `김하율` |
| `baby.relation` | 히어로 이름 위 작은 문구 | `김도현 · 이서연의 딸` |
| `baby.eventLabel` | 행사 이름 (`의 첫 돌`, `D-day 문구`에 사용) | `첫 돌` |
| `event.dateISO` | D-Day·캘린더 계산용 날짜 `YYYY-MM-DD` (한국 시간) | `2027-01-17` |
| `event.dateShort` | 히어로 영문 날짜 표기 | `2027. 01. 17 SUN · 12:00 PM` |
| `event.dateText` | 날짜 카드 표기 | `2027년 1월 17일 (일) 낮 12시` |
| `event.ddayLabel` | D-day 문구 (`{ddayLabel}까지 N일 남았어요`) | `첫 돌` |
| `venue.name` / `hall` | 장소명·홀 | `진주 가든하우스` / `2층 연회홀` |
| `venue.address` | 주소 (복사 버튼이 이 값을 복사) | `경남 진주시 가좌산길 00` |
| `venue.mapQuery` | 네이버·카카오 지도 검색어 (실제 장소명 권장) | `진주 가든하우스` |
| `venue.note` | 주차 등 안내 (없으면 빈 문자열) | `건물 뒤 무료 주차장 …` |
| `greeting.title` | 인사말 제목 (`\n`으로 줄바꿈) | |
| `greeting.paragraphs` | 문단 배열 (각 문단 `\n` 줄바꿈 가능) | |
| `greeting.sign` | 서명 | `김도현 · 이서연 드림` |
| `heroImage.src` / `alt` | 히어로 사진 경로·대체 텍스트 | `images/hero.jpg` |
| `gallery[]` | 사진 배열 `{ src, alt, caption }`. **첫 장은 크게** 표시, 3장 권장 | |
| `gift.intro` | 계좌 안내 위 문구 | |
| `gift.accounts[]` | `{ side, bank, number, holder }` 배열 (2개까지 자연스러움) | `000-0000-0000` |
| `footer.credit` | 하단 크레딧 | `모바일 초대장 제작 · 호지 × 백설 사진공방` |
| `footer.note` | 하단 작은 문구 | `© 2027 김하율의 첫 돌` |

- `gallery`가 비어 있으면 갤러리 섹션, `gift.accounts`가 비어 있으면 마음 전하실 곳 섹션이 자동으로 숨겨집니다.
- `baby.eventLabel`이 `첫 돌`이 아니면(예: `백일`, `두 돌`) 그대로 문구에 반영됩니다.
- 색·글꼴은 `index.html` 맨 위 `:root` 변수(`--rose`, `--sage`, `--bg` 등)로 한 번에 바꿀 수 있습니다.
- 공유 미리보기(OG) 태그는 `<head>`의 `og:title`·`og:description`·`og:image`를 직접 수정하세요. `og:image`는 배포 후 `https://…/images/hero.jpg` 전체 주소를 권장합니다.

## 3. 들어 있는 기능

- **히어로 커버**: 아치형 프레임 사진 + 아기 이름 + 일시·장소
- **초대 인사말**: 제목·문단·서명
- **사진 갤러리**: 3장 (첫 장 크게) · 탭하면 **라이트박스**로 크게 보기 (좌우 스와이프·화살표·`Esc`)
- **날짜 & 캘린더**: 해당 월 달력에 당일 강조, 오늘 표시, **D-Day 자동 계산** (`D-30`/`D-DAY`/`D+`), 한국 시간(Asia/Seoul) 기준
- **오시는 길**: 주소 복사 버튼(성공 토스트), **네이버지도 / 카카오맵** 바로가기 버튼, 주차 안내
- **마음 전하실 곳**: 접이식 계좌 안내 + 계좌번호별 복사 버튼
- **하단 크레딧**: `모바일 초대장 제작 · 호지 × 백설 사진공방`
- 모바일 최적화(최대 440px, 크림 `#FBF9F6`), 스크롤 페이드인, `prefers-reduced-motion` 대응, 320px 폭까지 가로 넘침 없음

## 4. 카카오톡 공유 팁

- 링크를 카카오톡 채팅방에 붙이면 `<head>`의 `og:title`·`og:description`·`og:image`가 미리보기 카드로 보입니다. (카카오톡은 `og:image`를 전체 URL로 요구하니 배포 후 절대 주소로 바꿔 주세요.)
- 카카오 디벨로퍼스 앱 없이도 일반 링크 공유는 바로 됩니다. 카드형 공유 버튼이 필요하면 별도로 카카오 SDK를 추가하면 됩니다.

## 5. GitHub Pages 배포

`deploy.sh`는 저장소 생성 → 커밋·푸시 → Pages 활성화를 한 번에 합니다.

```bash
cd invite-sample
bash deploy.sh invite-sample     # 저장소 이름을 바꾸면 새 초대장 링크가 됩니다
```

배포 주소: `https://beaksul-jang.github.io/<저장소이름>/`

> **권한 메모**: Pickle의 GitHub 연결(@Beaksul-Jang, GitHub App `pickle`)로 `POST /user/repos`를 호출하면
> `403 Resource not accessible by integration`이 돌아옵니다. 저장소 생성에는 GitHub App의
> **Administration: Read & write** 권한이 필요한데 현재 연결에 이 권한이 없습니다.
> 해결 방법은 둘 중 하나입니다.
> 1. 사용자가 GitHub에서 빈 공개 저장소(`invite-sample`)를 직접 만든 뒤 `bash deploy.sh invite-sample` 실행
> 2. github.com/apps/pickle/installations/new 에서 연결 재설치 시 Administration 권한을 허용한 뒤 스크립트 실행
>
> Pages 활성화(`POST /repos/{owner}/{repo}/pages`)도 저장소가 생기면 같은 스크립트가 시도합니다.

## 6. 개인정보·사진 주의

- 공개 저장소에 올리는 것은 **인터넷 주소만 알면 누구나 사진을 볼 수 있다**는 뜻입니다.
- 실제 아기·가족 사진은 부모의 게시 동의를 받은 뒤 사용하고, 원하면 저장소를 삭제하거나 비공개로 전환해 링크를 내릴 수 있습니다.
- 계좌번호·연락처·집 주소 등은 초대받은 사람에게만 퍼지도록 링크 공유 범위를 관리하세요.
- 이 샘플의 모든 이미지(`images/*.jpg`)는 AI로 새로 만든 가상 일러스트이며 실제 인물·장소와 무관합니다.
