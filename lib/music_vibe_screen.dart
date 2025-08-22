import 'package:flutter/material.dart';
import 'current_food.dart'; // Import your current_food.dart file here

class MusicVibeScreen extends StatefulWidget {
  const MusicVibeScreen({super.key});

  @override
  State<MusicVibeScreen> createState() => _MusicVibeScreenState();
}

class _MusicVibeScreenState extends State<MusicVibeScreen> {
  final TextEditingController _musicTasteController = TextEditingController();
  final int maxSelectedTags = 3;

  final List<String> tags = [
    '#DesiBeats',
    '#SoulfulTunes',
    '#EDMJunkie',
    '#BollywoodClassics',
    '#HipHopHead',
    '#GhazalMood',
    '#IndieForever',
    '#ClassicalCalm',
    '#RainyDayPlaylist',
    '#PopAddict',
    '#DanceItOut',
    '#SadSongsHitHard',
    '#FeelGoodTunes',
    '#RoadTripPlaylist',
    '#ClassicRockhead',
  ];

  final List<String> selectedTags = [];

  void _toggleTag(String tag) {
    setState(() {
      if (selectedTags.contains(tag)) {
        selectedTags.remove(tag);
      } else {
        if (selectedTags.length < maxSelectedTags) {
          selectedTags.add(tag);
        }
      }
    });
  }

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

              // Back Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back),
              ),

              const SizedBox(height: 20),

              // Header
              const Text(
                'Your Music Vibe',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Sub-header
              const Text(
                'Your musical taste',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),

              const SizedBox(height: 10),

              // TextField for music input
              TextField(
                controller: _musicTasteController,
                decoration: InputDecoration(
                  hintText: 'Artists, songs, genres — whatever you vibe with',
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

              const SizedBox(height: 20),

              const Text(
                'Pick up to 3 tags that match your vibe',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 12),

              // Tags as chips
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 12,
                    children: tags.map((tag) {
                      final isSelected = selectedTags.contains(tag);
                      return ChoiceChip(
                        label: Text(tag),
                        selected: isSelected,
                        onSelected: (_) => _toggleTag(tag),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.black : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        selectedColor: Colors.orange.shade100,
                        backgroundColor: Colors.transparent,
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: isSelected ? Colors.orange : Colors.lightBlueAccent,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CurrentFoodScreen()),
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
                        style: TextStyle(fontSize: 16, color: Colors.black87),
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CurrentFoodScreen()),
                    );
                  },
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
