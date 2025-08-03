import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lottie/lottie.dart';

class OpenMapScreen extends StatelessWidget {
  const OpenMapScreen({super.key});

  final double carLat = 24.4876;
  final double carLng = 39.6491;

  Future<void> openGoogleMap() async {
    final Uri uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$carLat,$carLng&travelmode=walking',
    );

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      print('can not open URL $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'waqaf',
          style: TextStyle(fontSize: 25, color: Color(0xFFC4E9EC)),
        ),
        foregroundColor: Color(0xFFC4E9EC),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('asset/app/Location_animation.json', height: 300),

            const Text(
              'you want to get back to your car',
              selectionColor: Color(0xFF2D3480),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: openGoogleMap,
              icon: const Icon(
                Icons.map_outlined,
                color: const Color(0xFFC4E9EC),
              ),
              label: const Text(
                'open Google Maps',
                style: TextStyle(fontSize: 18, color: Color(0xFFC4E9EC)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 45, 52, 128),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
