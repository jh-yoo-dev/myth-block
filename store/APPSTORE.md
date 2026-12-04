# 신화 블록 — 앱스토어 출시 순서 (맥미니)

미리 준비된 것
- iOS 프로젝트(`ios/`): iPhone 전용, 번들 ID `dev.jhyoo.mythblock`, 버전 1.0.0, 세로 고정, 한국어, 암호화 신고 '아니요', 개인정보 매니페스트(`PrivacyInfo.xcprivacy`)
- 자동 업로드 설정(`ios/App/fastlane`): 빌드→TestFlight(`fastlane beta`), 스토어 문구·스크린샷(`fastlane metadata`)
- 스토어 문구(`ios/App/fastlane/metadata/ko`), 스크린샷 6.9형·6.5형 각 5장, 심사 메모

## 1. 맥미니 준비 (처음 한 번, 30분~1시간)
1. App Store에서 **Xcode** 설치 → 한 번 실행해서 추가 구성요소 설치 → Xcode ▸ Settings ▸ Accounts에서 애플 계정 로그인
2. 터미널:
   ```bash
   # Homebrew가 없으면: https://brew.sh 첫 줄 명령 실행
   brew install node fastlane
   git clone https://github.com/jh-yoo-dev/myth-block.git
   cd myth-block && npm install && npx cap sync ios
   npx cap open ios
   ```
3. Xcode 왼쪽 **App** → TARGETS **App** → **Signing & Capabilities** → *Automatically manage signing* 체크 → **Team**에서 본인 이름 선택
   (이때 번들 ID가 애플에 자동 등록됨)
4. 아이폰을 케이블로 연결 → 위쪽 기기 선택 → ▶ 실행 → 소리·소환·튜토리얼·백업 확인
   (처음엔 아이폰 설정 ▸ 일반 ▸ VPN 및 기기 관리에서 개발자 앱 신뢰)

## 2. App Store Connect에 앱 만들기 (웹, 5분)
https://appstoreconnect.apple.com → 앱 → **+ ▸ 신규 앱**
- 플랫폼 iOS / 이름 **신화 블록** (이미 있으면 `신화 블록: 영웅 소환 퍼즐`) / 기본 언어 **한국어**
- 번들 ID `dev.jhyoo.mythblock` / SKU `mythblock001` / 전체 접근

## 3. API 키 만들기 (웹, 3분) — 업로드 자동화용
사용자 및 액세스 ▸ **통합** ▸ App Store Connect API ▸ 팀 키 ▸ **+** → 이름 `fastlane`, 권한 **앱 관리**
- **AuthKey_XXXXXX.p8** 다운로드(한 번만 받을 수 있음, 안전한 곳에 보관. GitHub에 올리지 말 것)
- 화면의 **키 ID**, **발급자(Issuer) ID** 메모
- 팀 ID: https://developer.apple.com/account ▸ 멤버십 세부 사항 ▸ 팀 ID

## 4. 빌드 올리기 (터미널, 10~20분)
```bash
cd myth-block/ios/App
export ASC_KEY_ID=키ID
export ASC_ISSUER_ID=발급자ID
export ASC_KEY_PATH=~/Downloads/AuthKey_키ID.p8
export TEAM_ID=팀ID
fastlane beta        # 빌드 → TestFlight 업로드 (빌드 번호 자동 증가)
fastlane metadata    # 설명·키워드·스크린샷·심사 메모 업로드
```
- 업로드 후 10~30분 뒤 TestFlight에 빌드가 보임 → 아이폰 **TestFlight** 앱으로 설치해서 확인
- 지인 테스트: TestFlight ▸ 외부 테스터 그룹 ▸ 공개 링크(외부 테스트는 간단한 베타 심사 1일 정도)

## 5. 웹에서 직접 입력할 것 (자동화 안 되는 항목, 10분)
- `ios/App/fastlane/metadata/review_information/phone_number.txt`의 **전화번호**를 실제 번호로 바꾸거나, 웹 ▸ 앱 심사 정보에 입력
- **앱 개인정보**: 데이터 수집함 →
  - 식별자 ▸ 사용자 ID / 사용자 콘텐츠 ▸ 기타 사용자 콘텐츠(닉네임) / 게임 플레이 내용(점수·기록 백업)
  - 각 항목: 목적 "앱 기능", 사용자와 연결됨 "예", 추적 "아니요"
- **연령 등급**: 모든 질문 '없음'(사용자 생성 콘텐츠 질문이 있으면 '예' — 닉네임, 욕설 필터·신고 메일 있음)
- **가격 및 사용 가능 여부**: 무료, 국가는 우선 **대한민국**
- **앱 개인정보 처리방침 URL**은 문구 업로드 때 자동 입력됨

## 6. 심사 제출
1.0.0 버전 화면 ▸ 빌드 선택 ▸ **심사에 제출**. 보통 1~3일.
- 출시 방식은 "수동 출시"를 추천(승인 뒤 원하는 때 버튼으로 출시)

## 거절됐을 때
메일의 Guideline 번호와 문장을 그대로 Claude에게 붙여 주면 고칠 내용을 정리해 줌.

## 업데이트할 때
웹 게임(`docs/`) 수정 → `cd ios/App && fastlane beta` → App Store Connect에서 새 버전(1.0.1) 만들고 빌드 선택 → 심사 제출

## 보상형 광고 (AdMob, v2.7.0 / 앱 1.1)
- 광고는 사용자가 "📺 광고 보고" 버튼을 누를 때만: 실패 시 이어하기(광고를 못 불러오면 무료로 이어하기), 스테이지 클리어·무한 모드 코인 한 번 더, 하루 3회 무료 소환
- 맞춤형 광고 끔(npa), ATT 안 물음, 광고 등급 General(전체 이용가). 웹 버전엔 광고 없음
- 실제 광고 ID 적용 완료(2026-12-04, iOS). 안드로이드는 아직 테스트 ID. ID를 바꿀 곳:
  1. `evoria6/ads.js`의 `AD_CFG` → `test:false`, `rewardIos`(보상형 광고 단위 ID) — Claude에게 ID를 알려 주면 바꿔 줌
  2. `ios/App/App/Info.plist`의 `GADApplicationIdentifier` (앱 ID, `~`가 들어간 것)
  3. (안드로이드 낼 때) `AndroidManifest.xml`의 `APPLICATION_ID`
- 실제 ID로 바꾼 뒤 내 폰으로 테스트할 땐 AdMob ▸ 설정 ▸ 테스트 기기에 내 아이폰을 등록(내 광고를 직접 누르면 계정 정지 위험)
- App Store Connect ▸ 앱 개인정보에 추가: 위치 ▸ 대략적 위치, 식별자 ▸ 기기 ID, 사용 데이터 ▸ 제품 상호 작용·광고 데이터, 진단 ▸ 충돌·성능 데이터 — 목적 "타사 광고"(진단은 "앱 기능"도), 사용자와 연결 "아니요", 추적 "아니요"
- app-ads.txt: AdMob이 주는 한 줄을 개발자 웹사이트 도메인 최상위에 올려야 광고가 제대로 채워짐(나중에 `jh-yoo-dev.github.io` 저장소로)

## 출석 보상 · 일일 미션 (v2.8.0, 앱 1.2에 포함 예정)
- 출석: 7일 주기(50·60·70·80·100·120·300코인), 연속이 아니라 누적(하루 빠져도 초기화 없음), 수령 후 광고를 보면 같은 양 한 번 더(하루 1번). 그날 처음 홈에 오면 출석 창이 자동으로 뜸
- 미션: 매일 3개(줄 지우기·스테이지 클리어·소환·콤보·스킬·무한 모드 판 수·점수 중 날짜 기준으로 고정 선택), 개당 40~80코인 + 3개 모두 완료 보너스 100코인, 자정에 새 미션
- 코인이 100 미만이면 "소환" 미션은 제외(못 깨는 미션 방지). 튜토리얼·연습 중엔 진행 안 올라감
- 시계를 과거로 돌려도 날짜가 뒤로 가지 않음(반복 수령 방지)
- 앱스토어에 올리려면(1.1이 심사 중이므로 새 버전으로): `MARKETING_VERSION`을 1.2로(`ios/App/App.xcodeproj/project.pbxproj` 2곳), `ios/App/fastlane/Fastfile`의 `app_version`을 "1.2"로 바꾼 뒤 `fastlane beta`
