import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'consult_screen.dart';

class CaseDetailScreen extends StatelessWidget {
  final InsuranceCase insuranceCase;
  final Disease disease;

  const CaseDetailScreen({super.key, required this.insuranceCase, required this.disease});

  @override
  Widget build(BuildContext context) {
    final c = insuranceCase;
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('사례 상세'),
        backgroundColor: AppTheme.navy,
        foregroundColor: AppTheme.white,
        elevation: 0,
      ),
      bottomNavigationBar: _buildBottomCTA(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAmountHeader(c),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBasicInfo(c),
                  const SizedBox(height: 20),
                  _buildMedicalInfo(c),
                  const SizedBox(height: 20),
                  _buildTimeline(c),
                  const SizedBox(height: 20),
                  _buildTags(c),
                  const SizedBox(height: 20),
                  _buildPrivateSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountHeader(InsuranceCase c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.navy, AppTheme.navyLight],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 사고 유형 뱃지
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(c.accidentType,
              style: const TextStyle(fontSize: 12, color: AppTheme.white, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(height: 12),
          Text(c.title,
            style: const TextStyle(color: AppTheme.white, fontSize: 17, fontWeight: FontWeight.w700, height: 1.4)),
          const SizedBox(height: 16),
          // 금액 비교 박스
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('보험사 최초 제시', style: TextStyle(fontSize: 11, color: AppTheme.white.withOpacity(0.7))),
                      const SizedBox(height: 6),
                      Text(
                        c.initialAmount == 0 ? '부지급' : c.initialAmountText,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: c.initialAmount == 0 ? const Color(0xFFFF8080) : AppTheme.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    const Icon(Icons.arrow_forward, color: AppTheme.white, size: 18),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.success,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(c.increaseRatio,
                        style: const TextStyle(fontSize: 11, color: AppTheme.white, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('최종 수령액', style: TextStyle(fontSize: 11, color: AppTheme.white.withOpacity(0.7))),
                      const SizedBox(height: 6),
                      Text(c.finalAmountText,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF86EFAC))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfo(InsuranceCase c) {
    return _section(
      title: '기본 정보',
      child: Column(
        children: [
          InfoRow(label: '사고 유형', value: c.accidentType),
          const AppDivider(),
          InfoRow(label: '보험사', value: c.insuranceCompany),
          const AppDivider(),
          if (c.hospitalDays != null) ...[
            InfoRow(label: '입원 일수', value: '${c.hospitalDays}일'),
            const AppDivider(),
          ],
          if (c.healingPeriod != null) ...[
            InfoRow(label: '치료 기간', value: c.healingPeriod!),
            const AppDivider(),
          ],
          InfoRow(label: '소송 여부', value: c.lawsuit ? '소송 진행' : '소송 없음'),
          const AppDivider(),
          InfoRow(label: '합의 여부', value: c.settlement ? '합의 완료' : '미합의'),
        ],
      ),
    );
  }

  Widget _buildMedicalInfo(InsuranceCase c) {
    return _section(
      title: '의료 정보',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (c.diagnosis != null) ...[
            InfoRow(label: '진단명', value: c.diagnosis!),
            const AppDivider(),
          ],
          if (c.treatment != null)
            InfoRow(label: '치료 내용', value: c.treatment!),
        ],
      ),
    );
  }

  Widget _buildTimeline(InsuranceCase c) {
    return _section(
      title: '보험금 지급 과정',
      child: Column(
        children: [
          _timelineItem(
            step: '1',
            title: '사고 발생',
            subtitle: c.accidentType,
            isFirst: true,
          ),
          _timelineItem(
            step: '2',
            title: '보험사 최초 제시',
            subtitle: c.initialAmount == 0 ? '부지급 통보' : c.initialAmountText,
            valueColor: c.initialAmount == 0 ? const Color(0xFFDC2626) : AppTheme.textSecondary,
          ),
          _timelineItem(
            step: '3',
            title: '손해사정 진행',
            subtitle: '전문 손해사정사 검토 및 대응',
          ),
          _timelineItem(
            step: '4',
            title: '최종 수령',
            subtitle: c.finalAmountText,
            valueColor: AppTheme.success,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _timelineItem({
    required String step,
    required String title,
    required String subtitle,
    Color? valueColor,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28, height: 28,
              decoration: BoxDecoration(
                color: isLast ? AppTheme.success : AppTheme.navy,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(step, style: const TextStyle(color: AppTheme.white, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 36, color: AppTheme.borderLight),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                Text(subtitle,
                  style: TextStyle(fontSize: 13, color: valueColor ?? AppTheme.textSecondary,
                    fontWeight: valueColor != null ? FontWeight.w600 : FontWeight.w400)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTags(InsuranceCase c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('관련 태그', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: c.tagNames.map((t) => TagChip(label: t)).toList(),
        ),
      ],
    );
  }

  Widget _buildPrivateSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFCD34D).withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lock_outline, size: 16, color: Color(0xFFB45309)),
              SizedBox(width: 6),
              Text('쟁점 및 대응 전략', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFB45309))),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            '실제 쟁점 분석, 손해사정 의견, 대응 전략은 상담 신청 후 확인하실 수 있습니다.',
            style: TextStyle(fontSize: 13, color: Color(0xFF92400E), height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _section({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
          const SizedBox(height: 12),
          const AppDivider(),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _buildBottomCTA(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(top: BorderSide(color: AppTheme.borderLight)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ConsultScreen(insuranceCase: insuranceCase)),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.navy,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.assignment_outlined, size: 18, color: AppTheme.white),
              SizedBox(width: 8),
              Text('내 사건 검토 받기', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.white)),
            ],
          ),
        ),
      ),
    );
  }
}
