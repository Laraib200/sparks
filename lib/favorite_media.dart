import 'package:flutter/material.dart';

class FavoriteMediaScreen extends StatefulWidget {
  const FavoriteMediaScreen({super.key});

  @override
  State<FavoriteMediaScreen> createState() => _FavoriteMediaScreenState();
}

class _FavoriteMediaScreenState extends State<FavoriteMediaScreen> {
  final TextEditingController _mediaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Progress bar (Step indicator)
              LinearProgressIndicator(
                value: 0.5, // adjust this according to progress
                backgroundColor: Colors.grey.shade300,
                color: Colors.orange.shade200,
                minHeight: 3,
              ),

              const SizedBox(height: 20),

              // Back Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back),
              ),

              const SizedBox(height: 20),

              // Header
              const Text(
                'Your TV, Book, or Game Picks',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Sub-header
              const Text(
                'What are you into right now?',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),

              const SizedBox(height: 20),

              // TextField input
              TextField(
                controller: _mediaController,
                decoration: InputDecoration(
                  hintText:
                      'TV shows, movies, books, or games — whatever you’re enjoying',
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide:
                        const BorderSide(color: Colors.lightBlueAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide:
                        const BorderSide(color: Colors.lightBlueAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              const Spacer(),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Navigate to next screen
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
                        style:
                            TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_ios,
                          size: 16, color: Colors.black87),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Skip Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    // TODO: Skip action
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.lightBlueAccent),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Skip',
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
