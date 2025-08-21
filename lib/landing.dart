import 'package:flutter/material.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 🎉 Full Screen Confetti (background)
          Positioned.fill(
            child: Image.asset(
              "assets/images/confetti.png",
              fit: BoxFit.cover, // poori screen cover karega
              alignment: Alignment.center, // image ko centre align karega
            ),
          ),

          // 📍 Foreground Content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Welcome Text
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                    children: [
                      TextSpan(
                        text: "Welcome\n",
                        style: TextStyle(color: Colors.black),
                      ),
                      TextSpan(
                        text: "to Sparkle!",
                        style: TextStyle(color: Color(0xFFFFC36A)), // peachy yellow
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 200), // gap before bottom section

                // Bottom Section (Text + Button)
                Column(
                  children: [
                    const Text(
                      "Ready to find your spark?",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 220,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // 👇 Route updated to point to about_you.dart
                          Navigator.pushNamed(context, '/about_you');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFB3E5FC), // light blue
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Let’s Begin",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, color: Colors.black87),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
