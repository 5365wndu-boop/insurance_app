# 보험사례 탐색기 - Flutter 앱 MVP

## 프로젝트 구조

```
lib/
├── main.dart                        # 앱 진입점
├── theme/
│   └── app_theme.dart               # 네이비+화이트 디자인 시스템
├── models/
│   └── models.dart                  # Supabase 스키마 기반 모델
│       ├── BodyPart
│       ├── Disease
│       ├── InsuranceCase
│       ├── CaseImage
│       └── Tag
├── data/
│   └── mock_data.dart               # 하드코딩 목업 데이터 (Supabase 연결 전)
├── widgets/
│   └── common_widgets.dart          # 공통 UI 컴포넌트
│       ├── AmountBadge
│       ├── TagChip
│       ├── SectionHeader
│       ├── InfoRow
│       ├── AppDivider
│       └── EmptyState
└── screens/
    ├── home_screen.dart             # 홈 (인체 부위 선택)
    ├── disease_list_screen.dart     # 질환별 사례 리스트
    ├── case_detail_screen.dart      # 사례 상세 + CTA
    └── consult_screen.dart          # 상담 신청 화면
```

## 화면 플로우

```
HomeScreen
  → 부위 버튼 클릭
  → 질환 카드 표시
  → DiseaseListScreen (질환별 사례 리스트)
    → 사례 카드 클릭
    → CaseDetailScreen (사례 상세)
      → [내 사건 검토받기] 버튼
      → ConsultScreen (상담 CTA)
```

## Supabase 연결 시 변경 사항

`lib/data/mock_data.dart` → `lib/data/supabase_service.dart` 로 교체

```dart
// 예시 변환
// 기존 (mock)
final cases = MockData.casesForDisease(diseaseId);

// 변경 후 (Supabase)
final cases = await SupabaseService.getCasesForDisease(diseaseId);
```

테이블 구조:
- body_parts
- diseases  
- cases
- case_diseases (N:M)
- case_images
- tags
- case_tags (N:M)
- admins
- app_settings

## SVG 인체 교체 방법

`home_screen.dart`의 `_buildBodyPlaceholder()` 메서드를 아래로 교체:

```dart
Widget _buildBodyPlaceholder() {
  return SvgPicture.asset(
    'assets/svg/body_front.svg',
    // SVG 각 부위 id → onTap 연결
  );
}
```

## 실행 방법

```bash
flutter pub get
flutter run
```

## v0.2 예정

- [ ] Supabase 연결 (supabase_flutter 패키지)
- [ ] SVG 인체 일러스트 적용
- [ ] 검색 기능
- [ ] 보험사 / 사고유형 필터
- [ ] 상담 신청 폼 (이름, 연락처, 사고 내용)
- [ ] 로딩 상태 및 에러 처리
