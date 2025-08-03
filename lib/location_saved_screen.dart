import 'package:flutter/material.dart';
import 'package:waqaf/Screen/openScreen.dart';
import 'package:waqaf/home_screen.dart';

class LocationSavedScreen extends StatefulWidget {
  final String parkingCode;

  LocationSavedScreen({required this.parkingCode});

  @override
  _LocationSavedScreenState createState() => _LocationSavedScreenState();
}

class _LocationSavedScreenState extends State<LocationSavedScreen> {
  String savedLocation =
      'موقف الراشد مول، FJPX+W9V، شظاة، طريق الملك عبدالله، شظاة،، المدينة المنورة 42361';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4E9EC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 80),
            SizedBox(height: 20),
            Text(
              'Location Saved!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3480),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Your parking spot has been saved successfully',
              style: TextStyle(fontSize: 16, color: Color(0xFF2D3480)),
            ),
            SizedBox(height: 40),
            SizedBox(height: 20),
            Text(
              'Spot Code: ${widget.parkingCode}',
              style: TextStyle(fontSize: 16, color: Colors.grey[900]),
            ),
            SizedBox(height: 40),

            ElevatedButton.icon(
              icon: Icon(Icons.map, color: Color(0xFFC4E9EC)),
              label: Text('Where is my car? Open the map'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2D3480),
                foregroundColor: Color(0xFFC4E9EC),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OpenMapScreen()),
                );
              },
            ),

            SizedBox(height: 20),

            ElevatedButton.icon(
              icon: Icon(Icons.home, color: Color(0xFFC4E9EC)),
              label: Text('Back to Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2D3480),
                foregroundColor: Color(0xFFC4E9EC),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
