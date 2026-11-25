import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  static const Color aremaBlue = Color(0xFF0055FF);
  static const Color aremaDeepBlue = Color(0xFF071533);
  static const Color aremaGold = Color(0xFFFFC107);
  static const Color pitchDark = Color(0xFF080B14);

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    );

    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutCubic,
    );

    _scaleAnim = Tween<double>(begin: 0.88, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );

    _animController.forward();
    _checkSessionAndNavigate();
  }

  Future<void> _checkSessionAndNavigate() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      isLoggedIn ? '/home' : '/login',
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pitchDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background gradien gelap ala eFootball + nuansa Arema FC
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  aremaDeepBlue,
                  pitchDark,
                  Color(0xFF0B1326),
                ],
              ),
            ),
          ),

          // Cahaya spotlight biru & emas
          Positioned(
            top: -110,
            left: -70,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    aremaBlue.withValues(alpha: 0.35),
                    aremaBlue.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -130,
            right: -80,
            child: Container(
              width: 340,
              height: 340,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    aremaGold.withValues(alpha: 0.22),
                    aremaGold.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // Garis aksen dinamis gaya menu matchday eFootball
          CustomPaint(
            painter: _EFootballOverlayPainter(
              blueLine: aremaBlue.withValues(alpha: 0.28),
              goldLine: aremaGold.withValues(alpha: 0.24),
            ),
          ),

          // Konten utama
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 2),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: aremaBlue.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: aremaGold.withValues(alpha: 0.75),
                        ),
                      ),
                      child: const Text(
                        'eFOOTBALL EDITION • TUGAS 4',
                        style: TextStyle(
                          color: aremaGold,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: 116,
                      height: 132,
                      child: CustomPaint(
                        painter: _AremaEmblemPainter(
                          blue: aremaBlue,
                          darkBlue: aremaDeepBlue,
                          gold: aremaGold,
                        ),
                        child: const Center(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8),
                            child: Text(
                              'AFC',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                fontStyle: FontStyle.italic,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'AREMA FC',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 3.5,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(width: 28, height: 2, color: aremaGold),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            'SINGO EDAN',
                            style: TextStyle(
                              color: Color(0xFFB8C7E0),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 3.0,
                            ),
                          ),
                        ),
                        Container(width: 28, height: 2, color: aremaGold),
                      ],
                    ),

                    const Spacer(flex: 2),

                    const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(aremaGold),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'CHECKING SESSION...',
                      style: TextStyle(
                        color: Color(0xFF7D8FA9),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2.2,
                      ),
                    ),
                    const SizedBox(height: 36),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AremaEmblemPainter extends CustomPainter {
  final Color blue;
  final Color darkBlue;
  final Color gold;

  const _AremaEmblemPainter({
    required this.blue,
    required this.darkBlue,
    required this.gold,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shieldPath = Path()
      ..moveTo(w * 0.5, 0)
      ..lineTo(w, h * 0.2)
      ..lineTo(w * 0.86, h * 0.72)
      ..lineTo(w * 0.5, h)
      ..lineTo(w * 0.14, h * 0.72)
      ..lineTo(0, h * 0.2)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [blue, darkBlue],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final strokePaint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawPath(shieldPath, fillPaint);
    canvas.drawPath(shieldPath, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EFootballOverlayPainter extends CustomPainter {
  final Color blueLine;
  final Color goldLine;

  const _EFootballOverlayPainter({
    required this.blueLine,
    required this.goldLine,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()
      ..color = blueLine
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final p2 = Paint()
      ..color = goldLine
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.28),
      Offset(size.width, size.height * 0.14),
      p1,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.78),
      Offset(size.width, size.height * 0.64),
      p2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}