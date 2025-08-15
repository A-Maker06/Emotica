// lib/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import Firebase Authentication

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Text editing controllers to get text from input fields.
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // GlobalKey for form validation.
  bool _isLoading = false; // State to manage loading indicator during async operations.

  @override
  void dispose() {
    // Dispose controllers to free up resources when the widget is removed from the tree.
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Function to handle user login with Firebase Email and Password.
  void _loginUser() async {
    // Validate all fields in the form. If validation passes, proceed.
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true; // Show loading indicator to the user.
      });

      try {
        // Attempt to sign in with email and password using Firebase Auth.
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        // If login is successful, navigate to the home screen.
        // `mounted` check ensures the widget is still in the tree before navigating.
        if (mounted) {
          Navigator.pushReplacementNamed(context, '/home');
        }
      } on FirebaseAuthException catch (e) {
        // Handle specific Firebase authentication errors (e.g., wrong password, user not found).
        String message;
        if (e.code == 'user-not-found') {
          message = 'No user found for that email.';
        } else if (e.code == 'wrong-password') {
          message = 'Wrong password provided for that user.';
        } else if (e.code == 'invalid-email') {
          message = 'The email address is not valid.';
        } else {
          message = 'An authentication error occurred. Please try again.';
          debugPrint('Firebase Auth Error: ${e.code} - ${e.message}');
        }
        // Show a snackbar with the error message.
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message)),
          );
        }
      } catch (e) {
        // Catch any other unexpected errors during the login process.
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('An unexpected error occurred. Please try again.')),
          );
        }
        debugPrint('Login Error: $e');
      } finally {
        setState(() {
          _isLoading = false; // Hide loading indicator regardless of success or failure.
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: Theme.of(context).primaryColor, // App bar background color.
        foregroundColor: Colors.white, // App bar text/icon color.
        elevation: 0, // No shadow for the app bar.
      ),
      body: Container(
        // Gradient background for the login screen.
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
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0), // Padding around the form.
            child: Form(
              key: _formKey, // Assign the GlobalKey to the Form for validation.
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10), // Spacing
                  const Text(
                    'Sign in to continue your emotional journey.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40), // Spacing before input fields.

                  // Email Input Field
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress, // Optimized keyboard for email input.
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(Icons.email, color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2), // Semi-transparent fill.
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15), // Rounded corners.
                        borderSide: BorderSide.none, // No visible border.
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(color: Colors.white, width: 2), // Highlight on focus.
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white), // Text color.
                    cursorColor: Colors.white, // Cursor color.
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20), // Spacing

                  // Password Input Field
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true, // Hide text for password.
                    decoration: InputDecoration(
                      labelText: 'Password',
                      labelStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(Icons.lock, color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(color: Colors.white, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    cursorColor: Colors.white,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30), // Spacing

                  // Login Button with conditional loading indicator.
                  _isLoading
                      ? const CircularProgressIndicator(color: Colors.white) // Show spinner when loading.
                      : ElevatedButton(
                          onPressed: _loginUser, // Call login logic on press.
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white, // White button background.
                            foregroundColor: const Color(0xFF6B80F4), // Text color matching theme.
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30), // Highly rounded corners.
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                            minimumSize: const Size(double.infinity, 50), // Full width button.
                          ),
                          child: const Text(
                            'LOGIN',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                  const SizedBox(height: 20), // Spacing

                  // "Don't have an account?" text button to navigate to signup.
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/signup'); // Navigate to signup.
                    },
                    child: const Text(
                      "Don't have an account? Sign Up",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ),

                  // Optional: Google Sign-in button (UI placeholder using network image).
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      debugPrint('Google Sign-in clicked (Firebase integration not yet added)');
                      // TODO: Implement Google Sign-in with Firebase here.
                      // Requires additional setup in Firebase console and 'google_sign_in' package.
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.9), // Slightly transparent white.
                      foregroundColor: Colors.black87, // Dark text.
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    icon: Image.network( // Using a network image URL for Google logo.
                      'https://placehold.co/24x24/ffffff/4285F4?text=G', // Simple 'G' placeholder.
                      height: 24,
                      width: 24,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                          color: Colors.blue,
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.error, size: 24, color: Colors.red); // Fallback on error.
                      },
                    ),
                    label: const Text(
                      'Sign in with Google',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
