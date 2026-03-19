import 'package:flutter/material.dart';
import '../models/place.dart';

class PlaceDetailsScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(place.image), // ← صورة الوظيفة
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                place.description,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Text(
              'الميزات',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...place.skills.map((s) => Text('• $s')),
          ],
        ),
      ),
    );
  }
}
