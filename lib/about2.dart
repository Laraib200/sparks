import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class About2Screen extends StatefulWidget {
  const About2Screen({super.key});

  @override
  State<About2Screen> createState() => _About2ScreenState();
}

class _About2ScreenState extends State<About2Screen> {
  final FixedExtentScrollController _monthCtrl =
      FixedExtentScrollController(initialItem: 11);
  final FixedExtentScrollController _yearCtrl =
      FixedExtentScrollController(initialItem: DateTime.now().year - 1994);
  final FixedExtentScrollController _dayCtrl =
      FixedExtentScrollController(initialItem: 3);

  late int monthIndex = 11; // December (zero-based)
  late int year = 1994;
  late int day = 4;

  int get age {
    DateTime today = DateTime.now();
    int a = today.year - year;
    if (today.month < monthIndex + 1 ||
        (today.month == monthIndex + 1 && today.day < day)) {
      a--;
    }
    return a;
  }

  @override
  Widget build(BuildContext context) {
    final months = List.generate(12, (i) => Month(i + 1));
    final years =
        List.generate(DateTime.now().year - 1900 + 1, (i) => 1900 + i);
    final daysInMonth = DateTime(year, monthIndex + 2, 0).day;
    final days = List.generate(daysInMonth, (i) => i + 1);

    Widget buildPicker(
        List items, FixedExtentScrollController ctrl, Function(int) onChange) {
      return Expanded(
        child: CupertinoPicker.builder(
          scrollController: ctrl,
          itemExtent: 32,
          onSelectedItemChanged: onChange,
          selectionOverlay: BlueSelectionOverlay(),
          childCount: items.length,
          itemBuilder: (_, index) {
            bool isSelected = ctrl.selectedItem == index;
            return Center(
              child: Text(
                items[index].toString(),
                style: TextStyle(
                  color: isSelected ? Colors.orange : Colors.black87,
                  fontSize: 18,
                  fontWeight:
                      isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            );
          },
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back + Title
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "About You",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Birthdate label
              const Text("• Add Your Birthdate*",
                  style: TextStyle(fontSize: 16)),
              const SizedBox(height: 16),

              // Date pickers
              SizedBox(
                height: 150,
                child: Row(
                  children: [
                    buildPicker(months, _monthCtrl, (i) {
                      setState(() {
                        monthIndex = i;
                        day = 1;
                        _dayCtrl.jumpToItem(0);
                      });
                    }),
                    buildPicker(days, _dayCtrl, (i) {
                      setState(() {
                        day = days[i];
                      });
                    }),
                    buildPicker(years, _yearCtrl, (i) {
                      setState(() {
                        year = years[i];
                      });
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Age display
              Center(
                child: Text(
                  "You are $age years old",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 8),

              // Info note
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.lock_outline,
                        size: 20, color: Colors.orange),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Only your age will be shown on your profile — never your full birthdate.",
                        style:
                            TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),

              // Continue Button
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to Location screen
                      Navigator.pushNamed(context, "/location");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFB3E5FC),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "Continue",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, color: Colors.black87),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Month class for picker
class Month {
  final int num;
  Month(this.num);
  @override
  String toString() {
    const names = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return names[num - 1];
  }
}

// Custom selection overlay
class BlueSelectionOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(
        color: Colors.lightBlue.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
