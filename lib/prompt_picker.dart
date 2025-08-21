import 'package:flutter/material.dart';
import 'music_vibe_screen.dart'; // ✅ Import the next screen

class PromptPickerScreen extends StatelessWidget {
  const PromptPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prompts = [
      'A word that describes me',
      'I’d never say no to...',
      'My unpopular opinion',
      'One place I keep going back to',
      'I’m the kind of person who...',
      'One thing I probably shouldn’t admit on a dating app...',
      'If we date, prepare for...',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back Button
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back),
                      ),

                      const SizedBox(height: 20),

                      // Title
                      const Text(
                        'Your Prompt Picks',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        '•  Answer Up to 3 Prompts',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Prompt Inputs
                      for (var prompt in prompts) ...[
                        Text(
                          prompt,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          maxLines: 1,
                          decoration: InputDecoration(
                            hintText: 'Type here...',
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.lightBlueAccent),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.lightBlueAccent),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      const Spacer(),

                      // Continue Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            // ✅ Navigate to Music Vibe Screen
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MusicVibeScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black87),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Skip Button
                      Center(
                        child: TextButton(
                          onPressed: () {
                            // ✅ Also go to Music Vibe Screen on skip
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MusicVibeScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
