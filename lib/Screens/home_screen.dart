// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Required for sign out functionality.

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve the current user's email to display a personalized welcome message.
    // Falls back to 'Guest User' if no user is authenticated (shouldn't happen if navigating from auth).
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? 'Guest User';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emotica Dashboard'),
        backgroundColor: Theme.of(context).primaryColor, // App bar background.
        foregroundColor: Colors.white, // App bar text/icon color.
        actions: [
          // Logout button in the app bar.
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // Sign out the user from Firebase.
              await FirebaseAuth.instance.signOut();
              // After signing out, navigate back to the login screen, replacing the current route.
              // This is important for ensuring the authentication state is correctly reflected.
              Navigator.pushReplacementNamed(context, '/login');
            },
            tooltip: 'Logout', // Tooltip for accessibility.
          ),
        ],
      ),
      body: Container(
        // A simple background gradient for the home screen.
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE0F7FA), // Very light blue
              Color(0xFFB3E5FC), // Light blue
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.favorite_border, // A placeholder icon representing emotional well-being.
                size: 80,
                color: Color(0xFF6B80F4), // A color matching your app's theme.
              ),
              const SizedBox(height: 20), // Spacing
              Text(
                'Welcome, $userEmail!', // Personalized welcome message.
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6B80F4),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10), // Spacing
              const Text(
                'This is your personalized emotional wellness dashboard.',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40), // Spacing
              // Placeholder button to navigate to other features (e.g., Journal).
              ElevatedButton.icon(
                onPressed: () {
                  debugPrint('Journal button tapped!');
                  // TODO: Implement navigation to the Journal screen here.
                },
                icon: const Icon(Icons.edit_note), // Icon for journaling.
                label: const Text('Go to Journal'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B80F4), // Button background.
                  foregroundColor: Colors.white, // Button text/icon color.
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // Rounded corners for the button.
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

