import 'package:flutter/material.dart';
import '../services/audio_service.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int rating = 0;

  void submitRating() {
    if (rating == 0) return;

    if (rating >= 4) {
      AudioService.playCorrect();
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("شكراً لتقييم التطبيق ❤️"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تقييم التطبيق')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "قيّم التطبيق",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            /// ⭐ النجوم
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    Icons.star,
                    size: 35,
                    color: index < rating ? Colors.orange : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      rating = index + 1;
                    });
                  },
                );
              }),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: submitRating,
              child: const Text("إرسال التقييم"),
            ),
          ],
        ),
      ),
    );
  }
}