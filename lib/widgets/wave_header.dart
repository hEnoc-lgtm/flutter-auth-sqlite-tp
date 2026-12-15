import 'package:material_ui/material_ui.dart';

class WaveHeader extends StatelessWidget {
  const WaveHeader({super.key});

  static const Color primaryTeal = Color(0xFF005B66);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _WaveClipper(),
      child: Container(
        height: 220,
        width: double.infinity,
        color: primaryTeal,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 24, top: 16),
            child: Align(
              alignment: Alignment.topLeft,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF081420),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.psychology,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height - 105,
      size.width * 0.55,
      size.height - 45,
    );

    path.quadraticBezierTo(
      size.width * 0.80,
      size.height + 5,
      size.width,
      size.height - 55,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}