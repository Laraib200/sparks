import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCF9), // Light peach background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              // Back Arrow
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context); // Go back
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Logo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD9B3), // Soft peach
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'S',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Title
              const Text(
                "Let’s Get Started",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "CHOOSE AN OPTION TO SIGN UP",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(height: 32),

              // Phone Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.phone),
                  label: const Text("Phone Number"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD1EEFC),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    side: const BorderSide(color: Colors.black12),
                  ),
                  onPressed: () {
                    // Navigate to phone signup
                    Navigator.pushNamed(context, '/signup_phone');
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Email Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.email),
                  label: const Text("Email"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD1EEFC),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    side: const BorderSide(color: Colors.black12),
                  ),
                  onPressed: () {
                    // Navigate to email signup
                    Navigator.pushNamed(context, '/signup_email');
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Already have account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("ALREADY HAVE AN ACCOUNT? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/signin');
                    },
                    child: const Text(
                      "SIGN IN",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // OR continue
              const Text(
                "Or continue with Google or Apple",
                style: TextStyle(fontSize: 12),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Google
                  GestureDetector(
                    onTap: () {
                      // Handle Google sign in
                      debugPrint("Google sign in tapped");
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 24,
                      child: Image.asset(
                        'assets/images/google.png',
                        height: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Apple
                  GestureDetector(
                    onTap: () {
                      // Handle Apple sign in
                      debugPrint("Apple sign in tapped");
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 24,
                      child: Image.asset(
                        'assets/images/apple.png',
                        height: 24,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
