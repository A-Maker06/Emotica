// lib/screens/onboarding_screen.dart

import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Data structure for each onboarding slide.
  // Using network image URLs as placeholders for now.
  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Understand Your Emotions',
      'description': 'Journal your thoughts and let AI help you identify your feelings.',
      'image': 'https://placehold.co/250x250/6B80F4/ffffff?text=Journal%0AEntry', // Network illustration
    },
    {
      'title': 'Track Your Mood',
      'description': 'Visualize your emotional journey with a simple mood calendar and insightful graphs.',
      'image': 'https://placehold.co/250x250/6B80F4/ffffff?text=Mood%0ATracker', // Network illustration
    },
    {
      'title': 'Personalized Self-Care',
      'description': 'Receive tailored suggestions, motivational content, and stress-relief tools.',
      'image': 'https://placehold.co/250x250/6B80F4/ffffff?text=Self-Care%0ATools', // Network illustration
    },
    {
      'title': 'Your Emotional Companion',
      'description': 'Engage with our AI chatbot for support and connect to professional help when needed.',
      'image': 'https://placehold.co/250x250/6B80F4/ffffff?text=AI%0AChatbot', // Network illustration
    },
  ];

  @override
  void dispose() {
    _pageController.dispose(); // Dispose the controller to prevent memory leaks.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient for the onboarding screen.
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFB1C4F4),
                  Color(0xFF86A0F4),
                  Color(0xFF6B80F4),
                ],
              ),
            ),
          ),
          // PageView.builder to create swipeable onboarding slides.
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page; // Update current page index for dot indicators.
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Display illustration for the current slide using Image.network.
                    Image.network(
                      onboardingData[index]['image']!,
                      height: 250,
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
                        return const Icon(Icons.image, size: 250, color: Colors.red); // Fallback icon on error
                      },
                    ),
                    const SizedBox(height: 40), // Spacing
                    Text(
                      onboardingData[index]['title']!,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20), // Spacing
                    Text(
                      onboardingData[index]['description']!,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
          // Positioned dot indicators to show current page progress.
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => buildDot(index, context), // Helper to build each dot.
              ),
            ),
          ),
          // Positioned buttons for "SKIP", "NEXT", or "GET STARTED".
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Display SKIP button on all pages except the last one.
                if (_currentPage < onboardingData.length - 1)
                  TextButton(
                    onPressed: () {
                      _pageController.jumpToPage(onboardingData.length - 1); // Jump to the last page.
                    },
                    child: const Text(
                      'SKIP',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  )
                else
                  const SizedBox.shrink(), // Hide the button on the last page.

                // NEXT button or GET STARTED button on the last page.
                ElevatedButton(
                  onPressed: () {
                    if (_currentPage < onboardingData.length - 1) {
                      // Navigate to the next page.
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    } else {
                      // On the last page, navigate to the AuthWrapper to check login state.
                      Navigator.pushReplacementNamed(context, '/auth_wrapper');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white, // White background for the button.
                    foregroundColor: const Color(0xFF6B80F4), // Text color matching theme.
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30), // Rounded corners.
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: Text(
                    // Change button text based on whether it's the last page.
                    _currentPage < onboardingData.length - 1 ? 'NEXT' : 'GET STARTED',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget to build the animated dot indicators for the PageView.
  Widget buildDot(int index, BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200), // Smooth animation duration.
      margin: const EdgeInsets.only(right: 5), // Spacing between dots.
      height: 8,
      width: _currentPage == index ? 24 : 8, // Wider for the active dot.
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.white : Colors.white54, // Color based on active status.
        borderRadius: BorderRadius.circular(5), // Rounded shape for dots.
      ),
    );
  }
}
