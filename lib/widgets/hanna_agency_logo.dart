import 'package:flutter/material.dart';

/// Hanna Software Series — Agency ka HD logo (app icon jaisa, series ka andaaz): gehra neela background,
/// patli gold ring, gold "H" ke do sutoon, beech mein bottle.
/// Asal design: app_icon/hanna_agency_icon.svg (512 x 512) — yahan usi naap se CustomPaint.
class HannaAgencyLogo extends StatelessWidget {
  const HannaAgencyLogo({super.key, this.size = 64, this.glow = false});

  final double size;

  /// Gold chamak (hero / license / about par).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          if (glow) BoxShadow(color: const Color(0xFFE3B861).withValues(alpha: 0.35), blurRadius: size * 0.4),
          BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: size * 0.12, offset: Offset(0, size * 0.04)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: CustomPaint(size: Size.square(size), painter: const _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  Paint _vgrad(Rect r, List<Color> colors, [List<double>? stops]) => Paint()
    ..isAntiAlias = true
    ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors, stops: stops)
        .createShader(r);

  /// SVG ke saye jaisa (neeche 5, blur 6).
  void _shadow(Canvas canvas, RRect r) {
    canvas.drawRRect(
      r.shift(const Offset(0, 5)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);
    const full = Rect.fromLTWH(0, 0, 512, 512);

    // Background: gehra neela radial (Hanna series: har app ka apna rang)
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.24),
          radius: 0.75,
          colors: [Color(0xFF1B6D8E), Color(0xFF0B3A52), Color(0xFF041521)],
          stops: [0, 0.6, 1],
        ).createShader(full),
    );

    // Patli gold ring
    canvas.drawCircle(
      const Offset(256, 256),
      222,
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBE7A6), Color(0xFFE1B45A), Color(0xFFB98632), Color(0xFFF3D58C)],
          stops: [0, 0.45, 0.75, 1],
        ).createShader(const Rect.fromLTWH(34, 34, 444, 444)),
    );

    // Gold "H" sutoon
    final left = RRect.fromRectAndRadius(const Rect.fromLTWH(136, 124, 60, 264), const Radius.circular(30));
    final right = RRect.fromRectAndRadius(const Rect.fromLTWH(316, 124, 60, 264), const Radius.circular(30));
    const goldV = [Color(0xFFFCEBB3), Color(0xFFDDAE52), Color(0xFFA9772A)];
    _shadow(canvas, left);
    _shadow(canvas, right);
    canvas.drawRRect(left, _vgrad(left.outerRect, goldV, const [0, 0.5, 1]));
    canvas.drawRRect(right, _vgrad(right.outerRect, goldV, const [0, 0.5, 1]));

    // Beech mein bottle: jism, dhakkan, label
    const cream = [Color(0xFFFFFBF7), Color(0xFFF1DCD3)];
    final body = Path()
      ..moveTo(244, 192)
      ..lineTo(268, 192)
      ..lineTo(268, 214)
      ..cubicTo(268, 228, 288, 236, 288, 262)
      ..lineTo(288, 322)
      ..arcToPoint(const Offset(274, 336), radius: const Radius.circular(14))
      ..lineTo(238, 336)
      ..arcToPoint(const Offset(224, 322), radius: const Radius.circular(14))
      ..lineTo(224, 262)
      ..cubicTo(224, 236, 244, 228, 244, 214)
      ..close();
    final cap = RRect.fromRectAndRadius(const Rect.fromLTWH(240, 172, 32, 18), const Radius.circular(5));
    canvas.drawPath(
      body.shift(const Offset(0, 5)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(body, _vgrad(const Rect.fromLTWH(224, 192, 64, 144), cream));
    canvas.drawRRect(cap, _vgrad(cap.outerRect, const [Color(0xFFFFE09A), Color(0xFFE8962B)]));
    canvas.drawRect(const Rect.fromLTWH(224, 268, 64, 36), Paint()..color = const Color(0xFF0E7FA6));
    canvas.drawPath(
      Path()
        ..moveTo(224, 292)
        ..cubicTo(240, 280, 254, 300, 288, 282),
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = Colors.white,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}
