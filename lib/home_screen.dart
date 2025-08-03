import 'package:flutter/material.dart';
import 'login_screen .dart';
import 'qr_scanner_simulator_screen (2).dart';
import 'location_saved_screen.dart';

String? globalSavedSpot;

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool hasSavedLocation = false;
  String? savedLocation;

  @override
  void initState() {
    super.initState();
    _checkSavedLocation();
  }

  void _checkSavedLocation() {
    if (globalSavedSpot != null) {
      setState(() {
        hasSavedLocation = true;
        savedLocation = 'Your Spot: $globalSavedSpot';
      });
    } else {
      setState(() {
        hasSavedLocation = false;
        savedLocation = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4E9EC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D3480),
        title: Text('WAQAF', style: TextStyle(fontSize: 25)),
        foregroundColor: Color(0xFFC4E9EC),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            color: Color(0xFFC4E9EC),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_parking, size: 80, color: Color(0xFF2D3480)),
            SizedBox(height: 20),
            Text(
              'Welcome!',
              style: TextStyle(color: Color(0xFF2D3480), fontSize: 24),
            ),
            SizedBox(height: 40),
            ElevatedButton.icon(
              icon: Icon(Icons.qr_code_scanner, color: Color(0xFFC4E9EC)),
              label: Text('Scan QR (Simulator)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2D3480),
                foregroundColor: Color(0xFFC4E9EC),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QRScannerSimulatorScreen(),
                  ),
                ).then((_) {
                  _checkSavedLocation();
                });
              },
            ),
            SizedBox(height: 20),
            if (hasSavedLocation)
              ElevatedButton.icon(
                icon: Icon(Icons.navigation, color: Color(0xFFC4E9EC)),
                label: Text('Guide Me to My Spot'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2D3480),
                  foregroundColor: Color(0xFFC4E9EC),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LocationSavedScreen(
                        parkingCode: globalSavedSpot ?? 'Unknown',
                      ),
                    ),
                  );
                },
              ),
            SizedBox(height: 20),
            if (savedLocation != null)
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  savedLocation!,
                  style: TextStyle(fontSize: 18, color: Color(0xFF2D3480)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
