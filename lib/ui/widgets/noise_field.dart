import 'package:flutter/material.dart';

import '../../protocol/commands.dart';

/// Acoustic paths illustrate the mode, not microphone or playback activity.
class NoiseField extends StatelessWidget {
  const NoiseField({super.key, required this.family, required this.active, required this.child});

  final NoiseFamily? family;
  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final target = !active
        ? 0.0
        : switch (family) {
            NoiseFamily.cancel => -1.0,
            NoiseFamily.aware => 1.0,
            _ => 0.0,
          };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(padding: const EdgeInsets.fromLTRB(8, 18, 8, 0), child: child),
        ExcludeSemantics(
          child: RepaintBoundary(
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: target),
              duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (_, value, _) => SizedBox(
                height: 70,
                width: double.infinity,
                child: CustomPaint(painter: _AcousticPainter(value, active ? s.primary : s.outlineVariant)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AcousticPainter extends CustomPainter {
  const _AcousticPainter(this.mode, this.color);
  final double mode;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final mid = size.height / 2;
    for (var i = -2; i <= 2; i++) {
      final y = mid + i * 9;
      final inner = mid + i * (9 + mode * 7);
      final path = Path()
        ..moveTo(8, y)
        ..cubicTo(size.width * .3, y, size.width * .3, inner, size.width * .5, inner)
        ..cubicTo(size.width * .7, inner, size.width * .7, y, size.width - 8, y);
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(alpha: i == 0 ? .85 : .35)
          ..style = PaintingStyle.stroke
          ..strokeWidth = i == 0 ? 2 : 1
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_AcousticPainter old) => old.mode != mode || old.color != color;
}
