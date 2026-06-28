import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'case_detail_screen.dart';

class DiseaseListScreen extends StatelessWidget {
  final Disease disease;

  const DiseaseListScreen({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    final cases = MockData.casesForDisease(disease.id);
    final totalFinal = cases.fold<int>(0, (sum, c) => sum + c.finalAmount);
    final avgFinal = cases.isEmpty ? 0 : totalFinal ~/ cases.length;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: Text(disease.name),
        backgroundColor: AppTheme.navy,
        foregroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context, cases, avgFinal)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Row(
                children: [
                  Container(width: 3, height: 16, color: AppTheme.navy, margin: const EdgeInsets.only(right: 8)),
                  Text('실제 지급 사례 ${cases.length}건',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                ],
              ),
            ),
          ),
          if (cases.isEmpty)
            const SliverFillRemaining(
              child: EmptyState(
                icon: '📋',
                title: '사례를 준비 중입니다',
                subtitle: '곧 실제 지급 사례를 확인하실 수 있습니다.',
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _CaseCard(insuranceCase: cases[index], disease: disease),
                  ),
                  childCount: cases.length,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, List<InsuranceCase> cases, int avgFinal) {
    return Container(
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
          Text(disease.description,
            style: TextStyle(color: AppTheme.white.withOpacity(0.8), fontSize: 13)),
          const SizedBox(height: 16),
          Row(
            children: [
              _statBox('총 사례', '${cases.length}건'),
              const SizedBox(width: 12),
              _statBox('평균 수령액', '${(avgFinal / 10000).round()}만원'),
              const SizedBox(width: 12),
              _statBox('수술 사례',
                '${cases.where((c) => c.tagNames.contains('수술')).length}건'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: AppTheme.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 11, color: AppTheme.white.withOpacity(0.7))),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.white)),
          ],
        ),
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  final InsuranceCase insuranceCase;
  final Disease disease;

  const _CaseCard({required this.insuranceCase, required this.disease});

  @override
  Widget build(BuildContext context) {
    final c = insuranceCase;
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CaseDetailScreen(insuranceCase: c, disease: disease)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.borderLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (c.featured)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: const BoxDecoration(
                  color: AppTheme.navy,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: const Text('⭐ 주요 사례', style: TextStyle(fontSize: 11, color: AppTheme.white, fontWeight: FontWeight.w600)),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 사고 유형 + 보험사
                  Row(
                    children: [
                      _infoPill(c.accidentType, AppTheme.accentLight, AppTheme.accent),
                      const SizedBox(width: 6),
                      _infoPill(c.insuranceCompany, AppTheme.surface, AppTheme.textSecondary),
                      const Spacer(),
                      Icon(Icons.visibility_outlined, size: 12, color: AppTheme.textMuted),
                      const SizedBox(width: 3),
                      Text('${c.viewCount}', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(c.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary, height: 1.4),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Text(c.summary,
                    style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary, height: 1.5),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 14),
                  // 금액 비교
                  Row(
                    children: [
                      AmountBadge(
                        label: '보험사 최초',
                        amount: c.initialAmount == 0 ? '부지급' : c.initialAmountText,
                        color: c.initialAmount == 0 ? const Color(0xFFDC2626) : AppTheme.textSecondary,
                        bgColor: c.initialAmount == 0 ? const Color(0xFFFEF2F2) : AppTheme.surface,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(Icons.arrow_forward, size: 14, color: AppTheme.success),
                      ),
                      AmountBadge(
                        label: '최종 수령',
                        amount: c.finalAmountText,
                        color: AppTheme.success,
                        bgColor: AppTheme.successLight,
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.navy,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(c.increaseRatio,
                          style: const TextStyle(fontSize: 12, color: AppTheme.white, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // 태그
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: c.tagNames.map((t) => TagChip(label: t, isSmall: true)).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoPill(String text, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4), border: Border.all(color: textColor.withOpacity(0.2))),
      child: Text(text, style: TextStyle(fontSize: 11, color: textColor, fontWeight: FontWeight.w500)),
    );
  }
}
