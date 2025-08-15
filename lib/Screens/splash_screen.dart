// lib/screens/splash_screen.dart

import 'package:flutter/material.dart';
import 'dart:async'; // Required for the Timer class

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start a timer that navigates to the onboarding screen after a delay.
    Timer(const Duration(seconds: 3), () {
      // Ensure the widget is still mounted before attempting navigation
      // to prevent errors if the user taps the hidden button and the timer finishes later.
      if (mounted) {
        _navigateToOnboarding();
      }
    });
  }

  // Helper function to handle the navigation to the onboarding screen.
  void _navigateToOnboarding() {
    // Navigates to the '/onboarding' route, replacing the current route (splash screen)
    // in the navigation stack. This means the user cannot go back to the splash screen.
    Navigator.pushReplacementNamed(context, '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // The gradient background, matched to your provided image.
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFB1C4F4), // Light bluish-purple
              Color(0xFF86A0F4), // Medium bluish-purple
              Color(0xFF6B80F4), // Slightly darker bluish-purple
            ],
          ),
        ),
        child: Stack(
          children: [
            // Custom painter for the subtle wave/line patterns in the background.
            Positioned.fill(
              child: CustomPaint(
                painter: WavePainter(),
              ),
            ),
            // A radial gradient to create a light particle or bokeh effect in the background.
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withOpacity(0.1), // Faint white light source
                      Colors.transparent, // Transparent to blend into the background
                    ],
                    stops: const [0.0, 0.8], // Control the spread
                    radius: 0.7, // Size of the effect
                  ),
                ),
              ),
            ),
            // The main content of the splash screen, centered.
            Center(
              // GestureDetector makes the entire logo and text area tappable as a "hidden button".
              child: GestureDetector(
                onTap: () {
                  // When tapped, immediately navigate to the onboarding screen.
                  // This overrides the timer, allowing users to skip.
                  _navigateToOnboarding();
                  debugPrint('Splash screen skipped by hidden button!');
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // The container for the logo, with a circular shape, border, and inner gradient.
                    Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFE89BF2), // Outer purple ring
                          width: 3.0,
                        ),
                        gradient: const RadialGradient(
                          colors: [
                            Color(0xFFFFCC33), // Bright yellow/orange center for lightbulb glow
                            Color(0xFFFF9900), // Deeper orange edge
                          ],
                          stops: const [0.0, 0.8],
                        ),
                      ),
                      // USING A NETWORK IMAGE PLACEHOLDER FOR THE LOGO.
                      // FOR FINAL APP, REPLACE WITH YOUR LOCAL ASSET (Image.asset).
                      child: Image.network(
                        'https://placehold.co/120x120/86A0F4/ffffff?text=Emotica%0ALogo',
                        height: 80, // Adjust height as needed for visual fit
                        width: 80,  // Adjust width as needed for visual fit
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                            color: Colors.white,
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.error, size: 80, color: Colors.red); // Fallback on error
                        },
                      ),
                    ),
                    const SizedBox(height: 20), // Spacing below the logo
                    const Text(
                      'Emotica',
                      style: TextStyle(
                        fontFamily: 'Inter', // Ensure this font is set up in pubspec.yaml if custom
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2, // Adds space between letters
                      ),
                    ),
                    const SizedBox(height: 10), // Spacing below the title
                    const Text(
                      '\"Your AI-Powered Emotional Companion\"', // Your app's tagline
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 18,
                        color: Colors.white70, // Slightly transparent white
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CustomPainter to draw the subtle background wave lines for visual flair.
class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.2) // Faint, semi-transparent white
      ..style = PaintingStyle.stroke // Draw as an outline
      ..strokeWidth = 1.0; // Thin lines

    // Defines and draws the first wave path.
    final path1 = Path();
    path1.moveTo(0, size.height * 0.7);
    path1.quadraticBezierTo(
        size.width * 0.25, size.height * 0.6, size.width * 0.5, size.height * 0.7);
    path1.quadraticBezierTo(
        size.width * 0.75, size.height * 0.8, size.width, size.height * 0.7);
    canvas.drawPath(path1, paint);

    // Defines and draws the second wave path.
    final path2 = Path();
    path2.moveTo(0, size.height * 0.8);
    path2.quadraticBezierTo(
        size.width * 0.2, size.height * 0.7, size.width * 0.4, size.height * 0.8);
    path2.quadraticBezierTo(
        size.width * 0.6, size.height * 0.9, size.width * 0.8, size.height * 0.8);
    path2.quadraticBezierTo(
        size.width * 0.9, size.height * 0.7, size.width, size.height * 0.8);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // No need to repaint if the painter's properties haven't changed.
  }
}
