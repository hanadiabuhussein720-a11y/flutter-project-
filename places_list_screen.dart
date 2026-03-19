import 'package:flutter/material.dart';
import '../data/places_data.dart';
import 'place_details_screen.dart';

class CareerListScreen extends StatelessWidget {
  const CareerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المعالم الرئيسية')),

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgrounds/background2.jpg'),
            fit: BoxFit.cover,
          ),
        ),

        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: careersData.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),

          itemBuilder: (ctx, i) {
            final career = careersData[i];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        PlaceDetailsScreen(place: career),
                  ),
                );
              },

              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,

                child: Column(
                  children: [
                    Expanded(
                      child: Image.asset(
                        career.image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        career.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
