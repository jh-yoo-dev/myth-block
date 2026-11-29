# 신화 블록 — 앱스토어 출시 순서 (맥미니)

준비 끝난 것: iOS 프로젝트(`ios/`, iPhone 전용, 번들 ID `dev.jhyoo.mythblock`, 버전 1.0.0 빌드 1, 세로 고정, 암호화 신고 '아니요'), 아이콘·스플래시, 스크린샷(`store/screenshots/iphone-6.9-*.png`), 설명문·키워드·개인정보 라벨(`store/listing.md`), 개인정보 처리방침·약관 URL.

## 1. 애플 개발자 등록 (1회, 승인 1~2일)
1. 아이폰 설정에서 Apple 계정 **이중 인증** 켜기, 계정 이름이 **실명**인지 확인
2. 아이폰 **Apple Developer** 앱 → Account → Enroll → **개인(Individual)** → 연회비 결제
3. 이름은 한글 + 로마자 표기. 앱스토어 "판매자" 칸에 이 실명이 보임 (개발자 이름 칸은 "도트공장장"으로 따로 표시 가능)

## 2. 맥미니 준비
```bash
xcode-select --install          # 없으면
# App Store에서 Xcode 설치 후 한 번 실행해서 추가 구성요소 설치
git clone https://github.com/jh-yoo-dev/myth-block.git
cd myth-block
npm install
npx cap sync ios
npx cap open ios                # Xcode가 열림
```

## 3. Xcode 서명
1. Xcode → Settings → Accounts → **+** → Apple ID 로그인
2. 왼쪽 **App** 프로젝트 → TARGETS **App** → **Signing & Capabilities**
3. **Automatically manage signing** 체크, **Team**에서 본인 이름 선택
4. 위쪽 기기 선택을 내 아이폰(케이블 연결)으로 바꾸고 ▶ 실행 → 실제로 소리·소환 연출 확인
   (처음엔 아이폰 설정 → 일반 → VPN 및 기기 관리에서 개발자 신뢰 필요할 수 있음)

## 4. App Store Connect에 앱 만들기
https://appstoreconnect.apple.com → 앱 → **+ 신규 앱**
- 플랫폼 iOS / 이름 **신화 블록** (이미 있으면 "신화 블록: 영웅 소환 퍼즐") / 기본 언어 한국어
- 번들 ID `dev.jhyoo.mythblock` / SKU `mythblock001` / 사용자 접근 권한 전체

## 5. 빌드 올리기
1. Xcode 기기 선택을 **Any iOS Device (arm64)**
2. Product → **Archive** → 끝나면 Organizer 창 → **Distribute App** → **App Store Connect** → Upload
3. 10~30분 뒤 App Store Connect → TestFlight에 빌드가 보임 (내 아이폰에 TestFlight로 먼저 설치해 보기 추천)

## 6. 스토어 정보 입력 (`store/listing.md` 그대로 복사)
- 스크린샷: 6.9형 5장 (`iphone-6.9-1~5.png`)
- 프로모션 텍스트·설명·키워드·지원 URL(https://jh-yoo-dev.github.io/myth-block/)·마케팅 URL(같음)
- 저작권: `2026 도트공장장`
- 카테고리: 게임 › 퍼즐 / 보조 캐주얼
- **개인정보 처리방침 URL**: https://jh-yoo-dev.github.io/myth-block/privacy.html
- **앱 개인정보(App Privacy)**: 수집함 → 식별자(사용자 ID), 사용자 콘텐츠(기타: 닉네임), 게임 플레이 내용(점수) / 목적은 모두 "앱 기능" / 사용자와 연결됨 / 추적 안 함
- **연령 등급**: 모든 항목 '없음'. 사용자 생성 콘텐츠 질문이 있으면 '예'(닉네임) — 욕설 필터와 신고 메일 있음
- 가격: 무료 / 배포 국가: 우선 대한민국(나중에 확대)
- 앱 내 구입: 없음

## 7. 심사 제출
- 빌드 선택 → 심사 메모에 붙여넣기:
  > 로그인 없이 바로 플레이할 수 있는 블록 퍼즐입니다. 결제·광고는 없고, 선택 기능인 주간 랭킹만 익명 ID와 닉네임으로 서버를 사용합니다. 닉네임은 욕설 필터가 있으며, 설정 → 랭킹 기록 삭제로 데이터를 지울 수 있습니다.
  > This is a block puzzle game. No login, no ads, no in-app purchases. The optional weekly leaderboard uses an anonymous ID and a user-chosen nickname (profanity-filtered); users can delete it in Settings → 랭킹 기록 삭제. Report contact: jh.yoo.dev@gmail.com
- 수출 규정(암호화) 질문: 이미 Info.plist에 '아니요'로 들어가 있음
- **심사에 제출** → 보통 1~3일. 승인되면 "수동 출시"면 버튼 눌러 출시

## 나중에 업데이트할 때
`docs/index.html` 수정 → `npx cap sync ios` → Xcode에서 버전(1.0.1)·빌드 번호(2) 올리기 → Archive → 업로드 → 새 버전 심사
