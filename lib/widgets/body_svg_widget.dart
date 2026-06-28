import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// SVG 각 부위 id → body_parts 테이블의 id 매핑
const _svgToBodyPartId = {
  'head': 'bp_head',
  'neck': 'bp_neck',
  'chest': 'bp_chest',
  'abdomen': 'bp_abdomen',
  'pelvis': 'bp_pelvis',
  'left_shoulder': 'bp_lshoulder',
  'right_shoulder': 'bp_rshoulder',
  'left_upper_arm': 'bp_larm',
  'right_upper_arm': 'bp_rarm',
  'left_forearm': 'bp_larm',
  'right_forearm': 'bp_rarm',
  'left_hand': 'bp_lhand',
  'right_hand': 'bp_rhand',
  'left_thigh': 'bp_lthigh',
  'right_thigh': 'bp_rthigh',
  'left_knee': 'bp_lknee',
  'right_knee': 'bp_rknee',
  'left_calf': 'bp_lcalf',
  'right_calf': 'bp_rcalf',
  'left_foot': 'bp_lfoot',
  'right_foot': 'bp_rfoot',
};

class BodySvgWidget extends StatefulWidget {
  final String? selectedBodyPartId;
  final ValueChanged<String> onPartSelected; // bodyPartId 반환

  const BodySvgWidget({
    super.key,
    required this.selectedBodyPartId,
    required this.onPartSelected,
  });

  @override
  State<BodySvgWidget> createState() => _BodySvgWidgetState();
}

class _BodySvgWidgetState extends State<BodySvgWidget> {
  String? _hoveredSvgId;

  // 선택된 bodyPartId에 해당하는 svgId 목록 반환
  Set<String> get _selectedSvgIds {
    if (widget.selectedBodyPartId == null) return {};
    return _svgToBodyPartId.entries
        .where((e) => e.value == widget.selectedBodyPartId)
        .map((e) => e.key)
        .toSet();
  }

  Color _fillColor(String svgId) {
    if (_selectedSvgIds.contains(svgId)) return AppTheme.navy;
    if (_hoveredSvgId == svgId) return const Color(0xFF81C7FF);
    return const Color(0xFFF4F4F4);
  }

  Color _strokeColor(String svgId) {
    if (_selectedSvgIds.contains(svgId)) return AppTheme.navyDark;
    return const Color(0xFF333333);
  }

  void _onTap(String svgId) {
    final bodyPartId = _svgToBodyPartId[svgId];
    if (bodyPartId != null) widget.onPartSelected(bodyPartId);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // SVG viewBox: 300x700 → 화면 너비에 맞게 스케일
        final scale = constraints.maxWidth / 300;
        final height = 700 * scale;

        return SizedBox(
          width: constraints.maxWidth,
          height: height,
          child: CustomPaint(
            painter: _BodyPainter(
              selectedSvgIds: _selectedSvgIds,
              hoveredSvgId: _hoveredSvgId,
              fillColor: _fillColor,
              strokeColor: _strokeColor,
            ),
            child: Stack(
              children: _buildTapTargets(scale),
            ),
          ),
        );
      },
    );
  }

  // 각 부위의 탭 영역을 GestureDetector로 덮기
  List<Widget> _buildTapTargets(double scale) {
    final parts = _getPartGeometries();
    return parts.map((part) {
      return Positioned(
        left: part.left * scale,
        top: part.top * scale,
        width: part.width * scale,
        height: part.height * scale,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hoveredSvgId = part.svgId),
          onExit: (_) => setState(() => _hoveredSvgId = null),
          child: GestureDetector(
            onTap: () => _onTap(part.svgId),
            child: Container(color: Colors.transparent),
          ),
        ),
      );
    }).toList();
  }
}

// ── 각 부위 탭 영역 정의 (SVG 좌표 기준) ────────────────────────
class _PartGeometry {
  final String svgId;
  final double left, top, width, height;
  const _PartGeometry(this.svgId, this.left, this.top, this.width, this.height);
}

List<_PartGeometry> _getPartGeometries() => [
  // circle: cx-r, cy-r, r*2, r*2
  const _PartGeometry('head',           115, 15,  70,  70),
  // rect: x, y, w, h
  const _PartGeometry('neck',           138, 86,  24,  20),
  const _PartGeometry('chest',          110, 106, 80,  70),
  const _PartGeometry('abdomen',        118, 176, 64,  55),
  const _PartGeometry('pelvis',         112, 231, 76,  45),
  // shoulder circles
  const _PartGeometry('left_shoulder',  91,  113, 24,  24),
  const _PartGeometry('right_shoulder', 185, 113, 24,  24),
  // arms
  const _PartGeometry('left_upper_arm', 70,  130, 24,  80),
  const _PartGeometry('right_upper_arm',206, 130, 24,  80),
  const _PartGeometry('left_forearm',   70,  212, 22,  78),
  const _PartGeometry('right_forearm',  208, 212, 22,  78),
  // hands
  const _PartGeometry('left_hand',      68,  292, 26,  26),
  const _PartGeometry('right_hand',     206, 292, 26,  26),
  // thighs
  const _PartGeometry('left_thigh',     118, 278, 28,  120),
  const _PartGeometry('right_thigh',    154, 278, 28,  120),
  // knees
  const _PartGeometry('left_knee',      118, 398, 28,  28),
  const _PartGeometry('right_knee',     154, 398, 28,  28),
  // calves
  const _PartGeometry('left_calf',      118, 425, 28,  120),
  const _PartGeometry('right_calf',     154, 425, 28,  120),
  // feet (ellipse: cx-rx, cy-ry, rx*2, ry*2)
  const _PartGeometry('left_foot',      110, 560, 44,  20),
  const _PartGeometry('right_foot',     146, 560, 44,  20),
];

// ── CustomPainter: SVG를 Canvas로 직접 그리기 ────────────────────
// flutter_svg의 CSS hover 미지원 문제를 우회
class _BodyPainter extends CustomPainter {
  final Set<String> selectedSvgIds;
  final String? hoveredSvgId;
  final Color Function(String) fillColor;
  final Color Function(String) strokeColor;

  _BodyPainter({
    required this.selectedSvgIds,
    required this.hoveredSvgId,
    required this.fillColor,
    required this.strokeColor,
  });

  Paint _fill(String id) => Paint()..color = fillColor(id)..style = PaintingStyle.fill;
  Paint _stroke(String id) => Paint()
    ..color = strokeColor(id)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;

  void _drawPart(Canvas canvas, String id, VoidCallback draw) {
    draw();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 300; // scale factor

    void circle(String id, double cx, double cy, double r) {
      final center = Offset(cx * s, cy * s);
      canvas.drawCircle(center, r * s, _fill(id));
      canvas.drawCircle(center, r * s, _stroke(id));
    }

    void rect(String id, double x, double y, double w, double h, double rx) {
      final rr = RRect.fromRectAndRadius(
        Rect.fromLTWH(x * s, y * s, w * s, h * s),
        Radius.circular(rx * s),
      );
      canvas.drawRRect(rr, _fill(id));
      canvas.drawRRect(rr, _stroke(id));
    }

    void ellipse(String id, double cx, double cy, double rx, double ry) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx * s, cy * s), width: rx * 2 * s, height: ry * 2 * s),
        _fill(id),
      );
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx * s, cy * s), width: rx * 2 * s, height: ry * 2 * s),
        _stroke(id),
      );
    }

    // SVG 원본 좌표 그대로 사용
    circle('head',            150, 50,  35);
    rect  ('neck',            138, 86,  24, 20,  4);
    rect  ('chest',           110, 106, 80, 70,  10);
    rect  ('abdomen',         118, 176, 64, 55,  8);
    rect  ('pelvis',          112, 231, 76, 45,  8);
    circle('left_shoulder',   103, 125, 12);
    circle('right_shoulder',  197, 125, 12);
    rect  ('left_upper_arm',  70,  130, 24, 80,  10);
    rect  ('right_upper_arm', 206, 130, 24, 80,  10);
    rect  ('left_forearm',    70,  212, 22, 78,  10);
    rect  ('right_forearm',   208, 212, 22, 78,  10);
    circle('left_hand',       81,  305, 13);
    circle('right_hand',      219, 305, 13);
    rect  ('left_thigh',      118, 278, 28, 120, 12);
    rect  ('right_thigh',     154, 278, 28, 120, 12);
    circle('left_knee',       132, 412, 14);
    circle('right_knee',      168, 412, 14);
    rect  ('left_calf',       118, 425, 28, 120, 12);
    rect  ('right_calf',      154, 425, 28, 120, 12);
    ellipse('left_foot',      132, 570, 22, 10);
    ellipse('right_foot',     168, 570, 22, 10);
  }

  @override
  bool shouldRepaint(_BodyPainter old) =>
      old.selectedSvgIds != selectedSvgIds || old.hoveredSvgId != hoveredSvgId;
}
