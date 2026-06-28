import '../models/models.dart';

class MockData {
  // ── body_parts ──────────────────────────────────────────────
  static const List<BodyPart> bodyParts = [
    BodyPart(id: 'bp_head',       name: '머리',      svgId: 'head',           sortOrder: 1),
    BodyPart(id: 'bp_neck',       name: '목',        svgId: 'neck',           sortOrder: 2),
    BodyPart(id: 'bp_chest',      name: '가슴',      svgId: 'chest',          sortOrder: 3),
    BodyPart(id: 'bp_abdomen',    name: '복부',      svgId: 'abdomen',        sortOrder: 4),
    BodyPart(id: 'bp_lshoulder',  name: '왼쪽 어깨', svgId: 'left_shoulder',  sortOrder: 5),
    BodyPart(id: 'bp_rshoulder',  name: '오른쪽 어깨',svgId: 'right_shoulder', sortOrder: 6),
    BodyPart(id: 'bp_larm',       name: '왼팔',      svgId: 'left_arm',       sortOrder: 7),
    BodyPart(id: 'bp_rarm',       name: '오른팔',    svgId: 'right_arm',      sortOrder: 8),
    BodyPart(id: 'bp_lhand',      name: '왼손',      svgId: 'left_hand',      sortOrder: 9),
    BodyPart(id: 'bp_rhand',      name: '오른손',    svgId: 'right_hand',     sortOrder: 10),
    BodyPart(id: 'bp_pelvis',     name: '골반',      svgId: 'pelvis',         sortOrder: 11),
    BodyPart(id: 'bp_lthigh',     name: '왼쪽 허벅지',svgId: 'left_thigh',    sortOrder: 12),
    BodyPart(id: 'bp_rthigh',     name: '오른쪽 허벅지',svgId: 'right_thigh', sortOrder: 13),
    BodyPart(id: 'bp_lknee',      name: '왼쪽 무릎', svgId: 'left_knee',      sortOrder: 14),
    BodyPart(id: 'bp_rknee',      name: '오른쪽 무릎',svgId: 'right_knee',    sortOrder: 15),
    BodyPart(id: 'bp_lcalf',      name: '왼쪽 종아리',svgId: 'left_calf',     sortOrder: 16),
    BodyPart(id: 'bp_rcalf',      name: '오른쪽 종아리',svgId: 'right_calf',  sortOrder: 17),
    BodyPart(id: 'bp_lfoot',      name: '왼발',      svgId: 'left_foot',      sortOrder: 18),
    BodyPart(id: 'bp_rfoot',      name: '오른발',    svgId: 'right_foot',     sortOrder: 19),
  ];

  // ── diseases ────────────────────────────────────────────────
  static const List<Disease> diseases = [
    // 목
    Disease(id: 'd_neck_1', bodyPartId: 'bp_neck', name: '경추염좌', description: '목 인대 및 근육 손상', sortOrder: 1),
    Disease(id: 'd_neck_2', bodyPartId: 'bp_neck', name: '목디스크 (경추추간판탈출증)', description: '경추 디스크가 탈출하여 신경 압박', sortOrder: 2),
    Disease(id: 'd_neck_3', bodyPartId: 'bp_neck', name: '후종인대골화증', description: '척추 인대가 뼈처럼 굳는 희귀 질환', sortOrder: 3),

    // 어깨
    Disease(id: 'd_sh_1', bodyPartId: 'bp_lshoulder', name: '회전근개파열', description: '어깨 힘줄 파열', sortOrder: 1),
    Disease(id: 'd_sh_2', bodyPartId: 'bp_lshoulder', name: '어깨 충돌 증후군', description: '어깨 힘줄과 뼈의 충돌로 통증', sortOrder: 2),
    Disease(id: 'd_sh_3', bodyPartId: 'bp_lshoulder', name: '관절와순파열', description: '어깨 관절 연골 파열', sortOrder: 3),
    Disease(id: 'd_sh_1r', bodyPartId: 'bp_rshoulder', name: '회전근개파열', description: '어깨 힘줄 파열', sortOrder: 1),
    Disease(id: 'd_sh_2r', bodyPartId: 'bp_rshoulder', name: '어깨 충돌 증후군', description: '어깨 힘줄과 뼈의 충돌로 통증', sortOrder: 2),
    Disease(id: 'd_sh_3r', bodyPartId: 'bp_rshoulder', name: '관절와순파열', description: '어깨 관절 연골 파열', sortOrder: 3),

    // 무릎
    Disease(id: 'd_kn_1', bodyPartId: 'bp_lknee', name: '반월상연골파열', description: '무릎 연골 파열', sortOrder: 1),
    Disease(id: 'd_kn_2', bodyPartId: 'bp_lknee', name: '전방십자인대파열', description: '전방 십자인대 손상', sortOrder: 2),
    Disease(id: 'd_kn_3', bodyPartId: 'bp_lknee', name: '후방십자인대파열', description: '후방 십자인대 손상', sortOrder: 3),
    Disease(id: 'd_kn_4', bodyPartId: 'bp_lknee', name: '슬개골 골절', description: '무릎뼈 골절', sortOrder: 4),
    Disease(id: 'd_kn_1r', bodyPartId: 'bp_rknee', name: '반월상연골파열', description: '무릎 연골 파열', sortOrder: 1),
    Disease(id: 'd_kn_2r', bodyPartId: 'bp_rknee', name: '전방십자인대파열', description: '전방 십자인대 손상', sortOrder: 2),
    Disease(id: 'd_kn_3r', bodyPartId: 'bp_rknee', name: '후방십자인대파열', description: '후방 십자인대 손상', sortOrder: 3),

    // 허리
    Disease(id: 'd_ab_1', bodyPartId: 'bp_abdomen', name: '요추염좌', description: '허리 근육 및 인대 손상', sortOrder: 1),
    Disease(id: 'd_ab_2', bodyPartId: 'bp_abdomen', name: '요추 추간판탈출증 (허리디스크)', description: '허리 디스크 탈출로 신경 압박', sortOrder: 2),
    Disease(id: 'd_ab_3', bodyPartId: 'bp_abdomen', name: '척추압박골절', description: '척추뼈 압박 골절', sortOrder: 3),

    // 머리
    Disease(id: 'd_hd_1', bodyPartId: 'bp_head', name: '뇌진탕', description: '머리 충격으로 인한 뇌 손상', sortOrder: 1),
    Disease(id: 'd_hd_2', bodyPartId: 'bp_head', name: '외상성 뇌손상 (TBI)', description: '교통사고 등으로 인한 뇌 손상', sortOrder: 2),
    Disease(id: 'd_hd_3', bodyPartId: 'bp_head', name: '두개골 골절', description: '두개골 파열 및 골절', sortOrder: 3),
  ];

  // ── cases ────────────────────────────────────────────────────
  static const List<InsuranceCase> cases = [
    InsuranceCase(
      id: 'case_001',
      title: '후방추돌 후 목디스크 수술 - 보험사 거절 후 재심사',
      summary: '신호 대기 중 후방 추돌로 목디스크 진단. 보험사 최초 320만원 제시 → 최종 640만원 수령.',
      accidentType: '교통사고 (후방추돌)',
      initialAmount: 3200000,
      finalAmount: 6400000,
      increaseAmount: 3200000,
      healingPeriod: '6개월',
      hospitalDays: 14,
      lawsuit: false,
      settlement: true,
      insuranceCompany: '삼성화재',
      difficulty: 'medium',
      published: true,
      featured: true,
      viewCount: 284,
      diagnosis: '경추 4-5번 추간판탈출증, 경추염좌',
      treatment: '물리치료 3개월, 경막외차단술 2회, 경추 수술적 치료',
      diseaseIds: ['d_neck_2', 'd_neck_1'],
      tagNames: ['후방추돌', '수술', '합의', '디스크'],
    ),
    InsuranceCase(
      id: 'case_002',
      title: '계단 낙상으로 인한 반월상연골파열 - 초기 부지급 후 지급',
      summary: '계단에서 미끄러져 무릎 반월상연골 파열. 보험사 부지급 통보 후 손해사정으로 지급 확보.',
      accidentType: '일상 사고 (낙상)',
      initialAmount: 0,
      finalAmount: 4800000,
      increaseAmount: 4800000,
      healingPeriod: '4개월',
      hospitalDays: 7,
      lawsuit: false,
      settlement: true,
      insuranceCompany: 'KB손해보험',
      difficulty: 'hard',
      published: true,
      featured: true,
      viewCount: 197,
      diagnosis: '우측 반월상연골 파열, 전방십자인대 부분 파열',
      treatment: '관절경 수술, 재활치료 3개월',
      diseaseIds: ['d_kn_1r', 'd_kn_2r'],
      tagNames: ['낙상', '부지급', '수술', '무릎'],
    ),
    InsuranceCase(
      id: 'case_003',
      title: '공장 작업 중 어깨 회전근개파열 - 산재 병행 처리',
      summary: '공장 작업 중 어깨 부상으로 회전근개 파열. 산재보험과 개인상해보험 병행 수령.',
      accidentType: '산업재해',
      initialAmount: 5000000,
      finalAmount: 12000000,
      increaseAmount: 7000000,
      healingPeriod: '8개월',
      hospitalDays: 21,
      lawsuit: false,
      settlement: true,
      insuranceCompany: '현대해상',
      difficulty: 'hard',
      published: true,
      featured: false,
      viewCount: 143,
      diagnosis: '우측 회전근개 완전 파열',
      treatment: '관절경 봉합 수술, 재활치료 6개월',
      diseaseIds: ['d_sh_1r'],
      tagNames: ['산재', '어깨', '수술'],
    ),
    InsuranceCase(
      id: 'case_004',
      title: '교통사고 허리디스크 후유장해 인정',
      summary: '교통사고 후 허리디스크로 후유장해 진단. 보험사 장해 미인정 → 손해사정 후 장해 인정.',
      accidentType: '교통사고',
      initialAmount: 8000000,
      finalAmount: 22000000,
      increaseAmount: 14000000,
      healingPeriod: '12개월',
      hospitalDays: 30,
      lawsuit: true,
      settlement: false,
      insuranceCompany: 'DB손해보험',
      difficulty: 'hard',
      published: true,
      featured: true,
      viewCount: 312,
      diagnosis: '요추 4-5번 추간판탈출증, 후유장해 11급',
      treatment: '보존적 치료, 신경차단술, 수술적 치료',
      diseaseIds: ['d_ab_2'],
      tagNames: ['교통사고', '후유장해', '소송', '허리'],
    ),
    InsuranceCase(
      id: 'case_005',
      title: '스키장 사고 무릎 전방십자인대파열',
      summary: '스키장 슬로프 충돌 사고로 전방십자인대 파열. 레저보험 + 상해보험 동시 청구.',
      accidentType: '레저 사고',
      initialAmount: 2500000,
      finalAmount: 5500000,
      increaseAmount: 3000000,
      healingPeriod: '5개월',
      hospitalDays: 10,
      lawsuit: false,
      settlement: true,
      insuranceCompany: '메리츠화재',
      difficulty: 'medium',
      published: true,
      featured: false,
      viewCount: 98,
      diagnosis: '좌측 전방십자인대 완전 파열',
      treatment: '관절경 인대 재건술, 재활치료',
      diseaseIds: ['d_kn_2'],
      tagNames: ['레저', '무릎', '수술', '합의'],
    ),
    InsuranceCase(
      id: 'case_006',
      title: '뇌진탕 후 외상 후 스트레스 장애(PTSD) 동반 인정',
      summary: '교통사고로 뇌진탕과 PTSD 진단. 정신과 치료비 및 위자료 추가 청구 성공.',
      accidentType: '교통사고',
      initialAmount: 1500000,
      finalAmount: 4200000,
      increaseAmount: 2700000,
      healingPeriod: '8개월',
      hospitalDays: 5,
      lawsuit: false,
      settlement: true,
      insuranceCompany: '삼성화재',
      difficulty: 'medium',
      published: true,
      featured: false,
      viewCount: 76,
      diagnosis: '뇌진탕, 외상 후 스트레스 장애',
      treatment: '응급치료, 신경과 치료, 정신건강의학과 치료',
      diseaseIds: ['d_hd_1'],
      tagNames: ['교통사고', 'PTSD', '합의', '뇌'],
    ),
  ];

  // ── helper methods ───────────────────────────────────────────
  static List<Disease> diseasesForBodyPart(String bodyPartId) {
    return diseases.where((d) => d.bodyPartId == bodyPartId && d.isActive).toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  static List<InsuranceCase> casesForDisease(String diseaseId) {
    return cases.where((c) => c.diseaseIds.contains(diseaseId) && c.published).toList();
  }

  static InsuranceCase? caseById(String id) {
    try {
      return cases.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  static BodyPart? bodyPartById(String id) {
    try {
      return bodyParts.firstWhere((b) => b.id == id);
    } catch (_) {
      return null;
    }
  }

  static Disease? diseaseById(String id) {
    try {
      return diseases.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }
}
