import 'package:flutter/material.dart';

/// Hanna Software Series — Agency ka HD logo (app icon jaisa, series ka andaaz): cola laal background,
/// patli gold ring, gold "H" ke do sutoon, beech mein 1.5 litre ki cola bottle (label par H).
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

    // Background: cola laal radial (Hanna series: har app ka apna rang)
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.24),
          radius: 0.75,
          colors: [Color(0xFFE0313A), Color(0xFFA30F1C), Color(0xFF4A040B)],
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
    final left = RRect.fromRectAndRadius(const Rect.fromLTWH(124, 124, 58, 264), const Radius.circular(29));
    final right = RRect.fromRectAndRadius(const Rect.fromLTWH(330, 124, 58, 264), const Radius.circular(29));
    const goldV = [Color(0xFFFCEBB3), Color(0xFFDDAE52), Color(0xFFA9772A)];
    _shadow(canvas, left);
    _shadow(canvas, right);
    canvas.drawRRect(left, _vgrad(left.outerRect, goldV, const [0, 0.5, 1]));
    canvas.drawRRect(right, _vgrad(right.outerRect, goldV, const [0, 0.5, 1]));

    // Beech mein cola bottle: jism, cola, label (H), chamak, dhakkan
    final body = Path()
      ..moveTo(241, 150)
      ..lineTo(271, 150)
      ..lineTo(271, 166)
      ..cubicTo(271, 190, 304, 200, 304, 240)
      ..lineTo(304, 262)
      ..cubicTo(304, 268, 299, 271, 299, 276)
      ..cubicTo(299, 281, 304, 284, 304, 290)
      ..lineTo(304, 340)
      ..cubicTo(304, 346, 299, 349, 299, 354)
      ..cubicTo(299, 359, 304, 362, 304, 368)
      ..lineTo(304, 378)
      ..arcToPoint(const Offset(286, 396), radius: const Radius.circular(18))
      ..lineTo(278, 396)
      ..cubicTo(274, 388, 270, 388, 266, 396)
      ..lineTo(246, 396)
      ..cubicTo(242, 388, 238, 388, 234, 396)
      ..lineTo(226, 396)
      ..arcToPoint(const Offset(208, 378), radius: const Radius.circular(18))
      ..lineTo(208, 368)
      ..cubicTo(208, 362, 213, 359, 213, 354)
      ..cubicTo(213, 349, 208, 346, 208, 340)
      ..lineTo(208, 290)
      ..cubicTo(208, 284, 213, 281, 213, 276)
      ..cubicTo(213, 271, 208, 268, 208, 262)
      ..lineTo(208, 240)
      ..cubicTo(208, 200, 241, 190, 241, 166)
      ..close();
    canvas.drawPath(
      body.shift(const Offset(0, 5)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    Paint fill(int c) => Paint()
      ..isAntiAlias = true
      ..color = Color(c);
    Paint line(int c, double w) => fill(c)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w;
    canvas.save();
    canvas.clipPath(body);
    canvas.drawRect(const Rect.fromLTWH(200, 140, 112, 60), fill(0xFFFFF4EC));
    const cola = Rect.fromLTWH(200, 196, 112, 204);
    canvas.drawRect(
        cola,
        Paint()
          ..shader = const LinearGradient(colors: [Color(0xFF2A0D06), Color(0xFF6B2A12), Color(0xFF2A0D06)], stops: [0, 0.45, 1]).createShader(cola));
    canvas.drawOval(Rect.fromCenter(center: const Offset(256, 196), width: 104, height: 14), fill(0xFF8A4420));
    canvas.drawRect(const Rect.fromLTWH(200, 238, 112, 100), fill(0xFFFFF7EA));
    canvas.drawPath(
        Path()
          ..moveTo(238, 262)
          ..lineTo(238, 314)
          ..moveTo(274, 262)
          ..lineTo(274, 314)
          ..moveTo(238, 288)
          ..lineTo(274, 288),
        line(0xFFB5121F, 11));
    canvas.drawRect(const Rect.fromLTWH(200, 238, 112, 5), fill(0xFFF3D58C));
    canvas.drawRect(const Rect.fromLTWH(200, 333, 112, 5), fill(0xFFF3D58C));
    canvas.drawLine(const Offset(222, 214), const Offset(222, 384), line(0x61FFFFFF, 9));
    canvas.drawCircle(const Offset(272, 222), 4.5, fill(0xA6FFFFFF));
    canvas.drawCircle(const Offset(284, 360), 4, fill(0x8CFFFFFF));
    canvas.drawCircle(const Offset(264, 372), 3, fill(0x8CFFFFFF));
    canvas.restore();
    canvas.drawPath(body, line(0xFFFFFFFF, 4));
    final cap = RRect.fromRectAndRadius(const Rect.fromLTWH(235, 118, 42, 27), const Radius.circular(7));
    canvas.drawRRect(cap, _vgrad(cap.outerRect, const [Color(0xFFFFE09A), Color(0xFFD99A2B)]));
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(237, 146, 38, 6), const Radius.circular(3)), fill(0xFFFFFFFF));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}
