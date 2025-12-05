import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // Black background
      body: Stack(
        children: [
          // 1. Global Background (Covers entire screen)
          const Positioned.fill(
            child: AuroraGradientBackground(),
          ),

          // 2. Scrollable Content (On top of background)
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Header Buttons ---
                  Padding(
                    padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _menuButton(),
                        _premiumButton(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- Title ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Create, explore,",
                          style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        Text(
                          "be inspired",
                          style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                              color: Colors.white70),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- Search Bar ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF080808).withOpacity(0.8),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: Colors.white24, width: 1.2),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.white54),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              style: GoogleFonts.poppins(color: Colors.white),
                              decoration: InputDecoration(
                                hintText: "Search...",
                                hintStyle:
                                GoogleFonts.poppins(color: Colors.white38),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- AI Cards ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: _aiCard("AI Text writer", context)),
                        const SizedBox(width: 14),
                        Expanded(child: _aiCard("AI voice Assistant", context)),
                        const SizedBox(width: 14),
                        Expanded(child: _aiCard("AI Image generator", context)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- History Section ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "History",
                          style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white),
                        ),
                        Text(
                          "See all",
                          style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white70),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // History Items
                  _historyItem("Code tutor", "How to use Visual Studio",
                      Icons.code, context),
                  _historyItem("Text writer", "Healthy eating tips",
                      Icons.text_fields, context),
                  _historyItem("Image generator",
                      "Dog in plaid coat in house in winter", Icons.image, context),
                  _historyItem("Text writer", "Best clothing combinations",
                      Icons.text_fields, context),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widgets Helpers ---

  Widget _menuButton() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFB80594), // Magenta
            Color(0xFFAD6267), // Rose
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Icon(Icons.menu, color: Colors.white, size: 24),
    );
  }

  Widget _premiumButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: Text(
        "Try Premium",
        style: GoogleFonts.poppins(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
      ),
    );
  }

  Widget _aiCard(String title, BuildContext ctx) {
    return InkWell(
      onTap: () => Navigator.pushNamed(ctx, '/chat'),
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: const Color(0xFF101010).withOpacity(0.8),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                textAlign: TextAlign.start,
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white)),
            const Align(
              alignment: Alignment.bottomRight,
              child: Icon(Icons.arrow_outward_rounded, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  Widget _historyItem(
      String title, String subtitle, IconData icon, BuildContext ctx) {
    return ListTile(
      onTap: () => Navigator.pushNamed(ctx, '/chat'),
      leading: CircleAvatar(
          backgroundColor: const Color(0xFFB80594).withOpacity(0.4),
          child: Icon(icon, color: Colors.white, size: 20)),
      title: Text(title,
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.w500)),
      subtitle:
      Text(subtitle, style: GoogleFonts.poppins(color: Colors.white70)),
      trailing:
      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white70),
    );
  }
}

// --------------------------------------------------------------------------
// Custom Aurora Painter Widget (Mathematical Sine Wave)
// --------------------------------------------------------------------------

class AuroraGradientBackground extends StatefulWidget {
  const AuroraGradientBackground({super.key});

  @override
  State<AuroraGradientBackground> createState() =>
      _AuroraGradientBackgroundState();
}

class _AuroraGradientBackgroundState extends State<AuroraGradientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // 5 second cycle for the wave animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: AuroraWavePainter(animationValue: _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class AuroraWavePainter extends CustomPainter {
  final double animationValue;

  AuroraWavePainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Base Black Background
    canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = const Color(0xFF0A0A0A));

    // Common blur for the soft aurora look
    final Paint blurPaint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);

    // --- Wave 1: Rose Color (The Edge/Background) ---
    // Drawn FIRST to be in the background.
    // Opacity 0.7 to be visible.
    _drawSineWave(
      canvas: canvas,
      size: size,
      paint: blurPaint..color = const Color(0xFFAD6267).withOpacity(0.7),
      amplitude: 110.0, // Slightly wider amplitude for the edge
      frequency: 1.0,
      phase: (animationValue * 2 * math.pi) + 2.0,
      baseY: size.height * 0.10, // Visible, slightly lower than Magenta
      thickness: 400.0,
    );

    // --- Wave 2: Magenta Color (The Inside/Core) ---
    // Drawn SECOND to be on TOP (Inside).
    // Opacity 0.8 for high visibility.
    _drawSineWave(
      canvas: canvas,
      size: size,
      paint: blurPaint..color = const Color(0xFFB80594).withOpacity(0.8),
      amplitude: 90.0,
      frequency: 1.2,
      phase: animationValue * 2 * math.pi,
      baseY: -size.height * 0.25, // Positioned higher up, visually "inside" the Rose band
      thickness: 350.0,
    );

    // --- Bottom Fade ---
    final Rect rect = Rect.fromLTWH(0, size.height * 0.5, size.width, size.height * 0.5);
    final Paint fadePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          const Color(0xFF0A0A0A).withOpacity(0.8),
          const Color(0xFF0A0A0A),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(rect);

    canvas.drawRect(rect, fadePaint);
  }

  void _drawSineWave({
    required Canvas canvas,
    required Size size,
    required Paint paint,
    required double amplitude,
    required double frequency,
    required double phase,
    required double baseY,
    required double thickness,
  }) {
    final Path path = Path();

    // Start slightly off-screen to the left
    path.moveTo(-50, baseY + amplitude * math.sin(-50 / size.width * 2 * math.pi * frequency + phase));

    // Draw the sine curve point by point for smoothness
    for (double x = 0; x <= size.width + 50; x += 10) {
      double y = baseY + amplitude * math.sin((x / size.width) * 2 * math.pi * frequency + phase);
      path.lineTo(x, y);
    }

    // Reverse path to create thickness
    for (double x = size.width + 50; x >= -50; x -= 10) {
      double y = (baseY + thickness) + amplitude * math.sin((x / size.width) * 2 * math.pi * frequency + phase);
      path.lineTo(x, y);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant AuroraWavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}