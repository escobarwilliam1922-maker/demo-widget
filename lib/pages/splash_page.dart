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
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;
  Timer? _navTimer;
  String _statusText = 'MEMERIKSA SESI PENGGUNA...';

  static const Color aremaBlue = Color(0xFF0055FF);
  static const Color aremaDeepBlue = Color(0xFF071533);
  static const Color aremaGold = Color(0xFFFFC107);
  static const Color pitchDark = Color(0xFF070A12);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _scaleAnim = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();
    _startAutoNavigation();
  }

  void _startAutoNavigation() {
    _navTimer = Timer(const Duration(seconds: 4), () {
      _goToNextRoute();
    });
  }

  Future<void> _goToNextRoute() async {
    _navTimer?.cancel();
    if (!mounted) return;

    setState(() {
      _statusText = 'MEMUAT HALAMAN TUJUAN...';
    });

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
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pitchDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Latar gelap gradasi biru Singo Edan ala menu eFootball
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  aremaDeepBlue,
                  pitchDark,
                  Color(0xFF0A1429),
                ],
              ),
            ),
          ),

          // Spotlight biru kiri atas
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              width: 360,
              height: 360,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    aremaBlue.withValues(alpha: 0.36),
                    aremaBlue.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // Spotlight emas kanan bawah
          Positioned(
            bottom: -140,
            right: -90,
            child: Container(
              width: 380,
              height: 380,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    aremaGold.withValues(alpha: 0.24),
                    aremaGold.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // Garis diagonal & sudut khas eFootball
          CustomPaint(
            painter: _EFootballPitchLinesPainter(
              blueAccent: aremaBlue.withValues(alpha: 0.32),
              goldAccent: aremaGold.withValues(alpha: 0.28),
            ),
          ),

          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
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
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: aremaBlue.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: aremaGold.withValues(alpha: 0.8),
                              ),
                            ),
                            child: const Text(
                              'eFOOTBALL EDITION • TUGAS 4',
                              style: TextStyle(
                                color: aremaGold,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2.0,
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Foto Gonzales dari lib/assets/gonzales.jpg dengan bingkai eFootball
                          Container(
                            width: 148,
                            height: 148,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: aremaGold,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: aremaBlue.withValues(alpha: 0.45),
                                  blurRadius: 24,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(21),
                              child: Image.asset(
                                'lib/assets/gonzales.jpg',
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                              ),
                            ),
                          ),

                          const SizedBox(height: 22),

                          const Text(
                            'AREMA FC',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              fontStyle: FontStyle.italic,
                              letterSpacing: 3.6,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(width: 32, height: 2, color: aremaGold),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Text(
                                  'SINGO EDAN • MATCHDAY UI',
                                  style: TextStyle(
                                    color: Color(0xFFC5D4EC),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 2.4,
                                  ),
                                ),
                              ),
                              Container(width: 32, height: 2, color: aremaGold),
                            ],
                          ),

                          const Spacer(flex: 2),

                          const SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.6,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(aremaGold),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _statusText,
                            style: const TextStyle(
                              color: Color(0xFF93A5C0),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 2.0,
                            ),
                          ),
                          const SizedBox(height: 14),

                          TextButton(
                            onPressed: _goToNextRoute,
                            child: const Text(
                              'Lanjutkan Sekarang →',
                              style: TextStyle(
                                color: aremaGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EFootballPitchLinesPainter extends CustomPainter {
  final Color blueAccent;
  final Color goldAccent;

  const _EFootballPitchLinesPainter({
    required this.blueAccent,
    required this.goldAccent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()
      ..color = blueAccent
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final p2 = Paint()
      ..color = goldAccent
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height * 0.24),
      Offset(size.width, size.height * 0.12),
      p1,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.82),
      Offset(size.width, size.height * 0.68),
      p2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}