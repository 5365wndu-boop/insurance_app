import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class ConsultScreen extends StatelessWidget {
  final InsuranceCase? insuranceCase;

  const ConsultScreen({super.key, this.insuranceCase});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('내 사건 검토받기'),
        backgroundColor: AppTheme.navy,
        foregroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).padding.bottom + 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (insuranceCase != null) _buildLinkedCase(),
            const SizedBox(height: 20),
            _buildExpertBox(),
            const SizedBox(height: 20),
            _buildProcess(),
            const SizedBox(height: 20),
            _buildContactButtons(context),
            const SizedBox(height: 20),
            _buildDisclaimer(),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkedCase() {
    final c = insuranceCase!;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.accentLight,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.link, size: 16, color: AppTheme.accent),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('확인한 사례', style: TextStyle(fontSize: 11, color: AppTheme.accent, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(c.title,
                  style: const TextStyle(fontSize: 13, color: AppTheme.textPrimary, fontWeight: FontWeight.w500),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpertBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.navy, AppTheme.navyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('전문 손해사정사가\n직접 검토해드립니다.',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.white, height: 1.4)),
          const SizedBox(height: 12),
          ...['무료 초기 검토', '보험금 누락 여부 확인', '대응 전략 수립', '진행 전 과정 동행'].map((item) =>
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, size: 16, color: Color(0xFF86EFAC)),
                  const SizedBox(width: 8),
                  Text(item, style: TextStyle(fontSize: 13, color: AppTheme.white.withOpacity(0.9))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcess() {
    final steps = [
      ('상담 신청', '전화 또는 카카오톡으로 접수'),
      ('서류 검토', '사고 경위 및 보험 서류 분석'),
      ('전략 수립', '최적 청구 방법 안내'),
      ('진행 동행', '보험사 대응 전 과정 지원'),
    ];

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
          const Text('진행 절차', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
          const SizedBox(height: 16),
          ...steps.asMap().entries.map((entry) {
            final i = entry.key;
            final step = entry.value;
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(
                        color: i == 0 ? AppTheme.navy : AppTheme.surface,
                        shape: BoxShape.circle,
                        border: i != 0 ? Border.all(color: AppTheme.borderLight) : null,
                      ),
                      child: Center(
                        child: Text('${i + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: i == 0 ? AppTheme.white : AppTheme.textSecondary,
                          )),
                      ),
                    ),
                    if (!isLast)
                      Container(width: 1, height: 32, color: AppTheme.borderLight),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 3, bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(step.$1, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                        const SizedBox(height: 2),
                        Text(step.$2, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildContactButtons(BuildContext context) {
    return Column(
      children: [
        _contactButton(
          context,
          icon: Icons.phone_outlined,
          label: '전화 상담 신청',
          subtitle: '평일 09:00 ~ 18:00',
          color: AppTheme.navy,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _contactButton(
          context,
          icon: Icons.chat_bubble_outline,
          label: '카카오톡 상담 신청',
          subtitle: '24시간 접수 · 빠른 답변',
          color: const Color(0xFFFAE300),
          textColor: const Color(0xFF391B1B),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _contactButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
    Color? textColor,
    required VoidCallback onTap,
  }) {
    final fgColor = textColor ?? AppTheme.white;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: Row(
          children: [
            Icon(icon, color: fgColor, size: 20),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: fgColor)),
                Text(subtitle, style: TextStyle(fontSize: 12, color: fgColor.withOpacity(0.7))),
              ],
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: fgColor, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: const Text(
        '관리자 페이지 따로 고객용 어플 따로 만들려고 합니다. 서버관리는 어떻게 하지... 흠',
        style: TextStyle(fontSize: 11, color: AppTheme.textMuted, height: 1.6),
      ),
    );
  }
}
