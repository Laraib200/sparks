import 'package:flutter/material.dart';
import 'bio_screen.dart'; // Ensure this import path is correct

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<bool> _imageSelected = List.filled(6, false);
  final List<TextEditingController> _captionControllers =
      List.generate(6, (_) => TextEditingController());

  @override
  void dispose() {
    for (final controller in _captionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _simulateImageAdd(int index) {
    setState(() {
      _imageSelected[index] = true;
    });
  }

  bool get _hasAtLeastOnePhoto => _imageSelected.contains(true);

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
              // Progress Bar
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: LinearProgressIndicator(
                  value: 0.7,
                  backgroundColor: Colors.grey,
                  valueColor: AlwaysStoppedAnimation(Colors.orangeAccent),
                ),
              ),

              const SizedBox(height: 20),

              // Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    "Let's Set Up Your Profile",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),
              const Text(
                "Add up to 6 photos — and feel free to caption each one.*",
                style: TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 24),

              // Main Profile Photo
              Center(
                child: GestureDetector(
                  onTap: () => _simulateImageAdd(0),
                  child: Column(
                    children: [
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey),
                          color: Colors.grey.shade100,
                        ),
                        child: _imageSelected[0]
                            ? Image.asset(
                                'assets/images/sample.jpg',
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.add_photo_alternate_outlined,
                                size: 40, color: Colors.black45),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Add Profile Photo",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Additional Photos with Captions
              Expanded(
                child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    final imgIndex = index + 1;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => _simulateImageAdd(imgIndex),
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.lightBlueAccent,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: _imageSelected[imgIndex]
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.asset(
                                        'assets/images/sample.jpg',
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : const Icon(Icons.add, color: Colors.blue),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _captionControllers[imgIndex],
                              decoration: InputDecoration(
                                hintText: "Add a caption...",
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(25),
                                  borderSide: const BorderSide(
                                      color: Colors.lightBlueAccent),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Continue Button
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _hasAtLeastOnePhoto
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const BioScreen(),
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlueAccent,
                      foregroundColor: Colors.black,
                      disabledBackgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      "Continue",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
