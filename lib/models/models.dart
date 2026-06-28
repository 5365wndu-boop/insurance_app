class BodyPart {
  final String id;
  final String name;
  final String svgId;
  final int sortOrder;

  const BodyPart({
    required this.id,
    required this.name,
    required this.svgId,
    required this.sortOrder,
  });
}

class Disease {
  final String id;
  final String bodyPartId;
  final String name;
  final String description;
  final int sortOrder;
  final bool isActive;

  const Disease({
    required this.id,
    required this.bodyPartId,
    required this.name,
    required this.description,
    required this.sortOrder,
    this.isActive = true,
  });
}

class CaseImage {
  final String id;
  final String url;
  final String? caption;
  final int sortOrder;

  const CaseImage({
    required this.id,
    required this.url,
    this.caption,
    this.sortOrder = 0,
  });
}

// Case model - matches cases table
class InsuranceCase {
  final String id;
  final String title;
  final String summary;
  final String accidentType;
  final int initialAmount;
  final int finalAmount;
  final int increaseAmount; // 💡 사실 이 필드가 있다면 계산 없이 사용도 가능하지만, 퍼센트 계산을 위해 아래 Getter를 개선합니다.
  final String? healingPeriod;
  final int? hospitalDays;
  final bool lawsuit;
  final bool settlement;
  final String insuranceCompany;
  final String difficulty;
  final bool published;
  final bool featured;
  final int viewCount;
  final String? diagnosis;
  final String? treatment;
  final List<String> diseaseIds;
  final List<String> tagNames;
  final List<CaseImage> images;

  const InsuranceCase({
    required this.id,
    required this.title,
    required this.summary,
    required this.accidentType,
    required this.initialAmount,
    required this.finalAmount,
    required this.increaseAmount,
    this.healingPeriod,
    this.hospitalDays,
    required this.lawsuit,
    required this.settlement,
    required this.insuranceCompany,
    required this.difficulty,
    required this.published,
    required this.featured,
    required this.viewCount,
    this.diagnosis,
    this.treatment,
    required this.diseaseIds,
    required this.tagNames,
    this.images = const [],
  });

  // 💡 완전히 안전하게 개선된 증가율 Getter
  String get increaseRatio {
    // 최초 제시액이 0원(부지급)인 경우
    if (initialAmount <= 0) {
      if (finalAmount > 0) return '신규수령'; // 부지급에서 받아낸 극적인 케이스 강조
      return '0%';
    }
    
    // 최종 수령액이 최초 제시액보다 적거나 같은 비정상 데이터 방어
    if (finalAmount <= initialAmount) {
      return '0%';
    }

    // 명확한 double 나눗셈을 위해 .toDouble() 사용 및 소수점 첫째 자리까지 표기
    final double ratio = ((finalAmount - initialAmount) / initialAmount) * 100;
    
    // 예: 125.4% -> +125.4% / 딱 떨어지면 125.0% 대신 정수로 하고 싶다면 지정을 변경할 수 있으나, toStringAsFixed(1)이 가장 안정적입니다.
    return '+${ratio.toStringAsFixed(1)}%';
  }

  // 💡 금액이 천원 단위까지 있을 경우를 대비한 문자열 반환 (예: 152.5만원 혹은 만원 미만 버림 처리)
  String get initialAmountText {
    if (initialAmount == 0) return '부지급';
    return '${(initialAmount / 10000).floor()}만원';
  }

  String get finalAmountText {
    return '${(finalAmount / 10000).floor()}만원';
  }
}