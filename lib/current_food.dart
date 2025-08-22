import 'package:flutter/material.dart';
import 'favorite_media.dart'; // Import FavoriteMediaScreen here

class CurrentFoodScreen extends StatefulWidget {
  const CurrentFoodScreen({super.key});

  @override
  State<CurrentFoodScreen> createState() => _CurrentFoodScreenState();
}

class _CurrentFoodScreenState extends State<CurrentFoodScreen> {
  final TextEditingController _foodController = TextEditingController();
  final List<String> tags = [
    '#Chai&chill',
    '#Coffeeismylovelanguage',
    '#Dal-chawallowyalist',
    '#Pizzaispersonality',
    '#Dessertbeforedinner',
    '#Streetfoodislife',
    '#Midnightsnacker',
    '#Finedining',
    '#Momos>everything',
    '#Notafussyeater',
    '#Ilivetoeat',
    '#Tryingeverycuisineonce',
  ];

  final List<String> selectedTags = [];

  void toggleTag(String tag) {
    setState(() {
      if (selectedTags.contains(tag)) {
        selectedTags.remove(tag);
      } else {
        if (selectedTags.length < 3) {
          selectedTags.add(tag);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Your Food Vibe'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Food you love:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _foodController,
              decoration: InputDecoration(
                hintText: 'Type here...',
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pick up to 3 tags that match your vibe:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags.map((tag) {
                final isSelected = selectedTags.contains(tag);
                return ChoiceChip(
                  label: Text(tag),
                  selected: isSelected,
                  onSelected: (_) => toggleTag(tag),
                  selectedColor: Colors.orange.shade100,
                  backgroundColor: Colors.transparent,
                  shape: StadiumBorder(
                    side: const BorderSide(
                      color: Color.fromARGB(255, 71, 225, 249),
                      width: 1,
                    ),
                  ),
                  labelStyle: TextStyle(
                    color: isSelected
                        ? Colors.black
                        : const Color.fromARGB(255, 25, 24, 22),
                    fontWeight: FontWeight.w500,
                  ),
                );
              }).toList(),
            ),
            const Spacer(),
            Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Navigate to FavoriteMediaScreen on Continue
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const FavoriteMediaScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.lightBlueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Continue'),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () {
                    // Navigate to FavoriteMediaScreen on Skip
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const FavoriteMediaScreen()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: const BorderSide(color: Colors.lightBlueAccent),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Skip',
                    style: TextStyle(color: Colors.lightBlueAccent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
