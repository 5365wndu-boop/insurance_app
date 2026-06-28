import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/body_svg_widget.dart';
import 'disease_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedBodyPartId;
  String _accidentType = '상해'; // 상해 / 질병

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildHero()),
          SliverToBoxAdapter(child: _buildTypeTab()),
          SliverToBoxAdapter(child: _buildBodySection()),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: AppTheme.navy,
      expandedHeight: 0,
      title: Row(
        children: [
          Container(
            width: 28, height: 28,
            decoration: BoxDecoration(color: AppTheme.white.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.shield_outlined, color: AppTheme.white, size: 16),
          ),
          const SizedBox(width: 8),
          const Text('보험사례 탐색기', style: TextStyle(color: AppTheme.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ],
      ),
      actions: [
        TextButton.icon(
          onPressed: () => _showConsultDialog(context),
          icon: const Icon(Icons.phone_outlined, size: 16, color: AppTheme.white),
          label: const Text('상담문의', style: TextStyle(color: AppTheme.white, fontSize: 13, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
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
          const Text(
            '내 사고와 비슷한\n보험금 지급 사례를\n찾아보세요.',
            style: TextStyle(
              color: AppTheme.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.4,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '실제 지급 사례 ${MockData.cases.length}건 · 무료 열람',
            style: TextStyle(color: AppTheme.white.withOpacity(0.7), fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeTab() {
    return Container(
      color: AppTheme.navy,
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: Row(
        children: [
          _typeTabButton('상해'),
          const SizedBox(width: 8),
          _typeTabButton('질병'),
        ],
      ),
    );
  }

  Widget _typeTabButton(String type) {
    final isSelected = _accidentType == type;
    return GestureDetector(
      onTap: () => setState(() { _accidentType = type; _selectedBodyPartId = null; }),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.white : AppTheme.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          type,
          style: TextStyle(
            color: isSelected ? AppTheme.navy : AppTheme.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildBodySection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('다친 부위를 선택하세요',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
          const SizedBox(height: 4),
          const Text('부위 선택. 지금은 머리만 만들었음 머리 누르시면 됩니다',
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
          const SizedBox(height: 20),
          // Placeholder: SVG 인체 자리 (나중에 교체)
          _buildBodyPlaceholder(),
          if (_selectedBodyPartId != null) ...[
            const SizedBox(height: 24),
            _buildDiseasePreview(),
          ],
        ],
      ),
    );
  }

  Widget _buildBodyPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderLight),
      ),
      padding: const EdgeInsets.all(16),
      child: BodySvgWidget(
        selectedBodyPartId: _selectedBodyPartId,
        onPartSelected: (bodyPartId) {
          setState(() {
            _selectedBodyPartId =
                _selectedBodyPartId == bodyPartId ? null : bodyPartId;
          });
        },
      ),
    );
  }

  Widget _bodyPartButton(BodyPart part, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() {
        _selectedBodyPartId = isSelected ? null : part.id;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.navy : AppTheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppTheme.navy : AppTheme.borderLight,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Text(
          part.name,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? AppTheme.white : AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildDiseasePreview() {
    final bodyPart = MockData.bodyPartById(_selectedBodyPartId!);
    final diseases = MockData.diseasesForBodyPart(_selectedBodyPartId!);
    if (diseases.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 3, height: 16, color: AppTheme.navy, margin: const EdgeInsets.only(right: 8)),
            Text('${bodyPart?.name ?? ''} 대표 질환',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
          ],
        ),
        const SizedBox(height: 12),
        ...diseases.map((d) => _diseaseCard(d)),
      ],
    );
  }

  Widget _diseaseCard(Disease disease) {
    final caseCount = MockData.casesForDisease(disease.id).length;
    return GestureDetector(
      onTap: caseCount > 0
          ? () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => DiseaseListScreen(disease: disease)))
          : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.borderLight),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(disease.name,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                  const SizedBox(height: 3),
                  Text(disease.description,
                    style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                ],
              ),
            ),
            if (caseCount > 0) ...[
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.successLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('지급사례 $caseCount건',
                      style: const TextStyle(fontSize: 11, color: AppTheme.success, fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 4),
                  const Icon(Icons.chevron_right, size: 16, color: AppTheme.textMuted),
                ],
              ),
            ] else
              const Text('사례 준비중', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          ],
        ),
      ),
    );
  }

  void _showConsultDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => const _ConsultSheet(),
    );
  }
}

class _ConsultSheet extends StatelessWidget {
  const _ConsultSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppTheme.borderLight, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          const Text('무료 상담 문의', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          const Text('전문 손해사정사가 직접 검토해드립니다.', style: TextStyle(color: AppTheme.textSecondary)),
          const SizedBox(height: 24),
          _consultOption(Icons.phone_outlined, '전화 상담', '평일 09:00 ~ 18:00', AppTheme.accent),
          const SizedBox(height: 12),
          _consultOption(Icons.chat_bubble_outline, '카카오톡 상담', '24시간 접수 가능', const Color(0xFFFAE300), textColor: const Color(0xFF391B1B)),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _consultOption(IconData icon, String title, String subtitle, Color color, {Color? textColor}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor ?? color, size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: textColor ?? color)),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
            ],
          ),
          const Spacer(),
          Icon(Icons.chevron_right, color: textColor ?? color, size: 18),
        ],
      ),
    );
  }
}
