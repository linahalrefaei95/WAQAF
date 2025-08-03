import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:waqaf/location_saved_screen.dart';

class QRScannerSimulatorScreen extends StatefulWidget {
  @override
  _QRScannerSimulatorScreenState createState() =>
      _QRScannerSimulatorScreenState();
}

class _QRScannerSimulatorScreenState extends State<QRScannerSimulatorScreen> {
  String? lastReservedSpot;
  int totalReserved = 0;

  @override
  void initState() {
    super.initState();
    fetchReservationStatus();
    Future.delayed(Duration(seconds: 2), () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              LocationSavedScreen(parkingCode: lastReservedSpot ?? 'null'),
        ),
      );
    });
  }

  void fetchReservationStatus() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('reserved')
        .get();

    if (snapshot.docs.isNotEmpty) {
      final reservedSpots = snapshot.docs.map((doc) => doc.id).toList();

      setState(() {
        lastReservedSpot = reservedSpots.last;
        totalReserved = reservedSpots.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4E9EC),
      appBar: AppBar(
        title: Text(
          "Parking Page",
          textDirection: TextDirection.rtl,
          style: TextStyle(fontSize: 25, color: Color(0xFFC4E9EC)),
        ),
        backgroundColor: Color(0xFF2D3480),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_2, size: 100, color: Color(0xFF2D3480)),
            SizedBox(height: 20),
            Text(
              'Scan Complete',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3480),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Showing the most recent reservation:',
              style: TextStyle(color: Color(0xFF2D3480), fontSize: 16),
            ),
            SizedBox(height: 30),

            if (lastReservedSpot != null)
              Container(
                padding: EdgeInsets.all(16),
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      'Last reserved spot: $lastReservedSpot',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3480),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Total reserved spots: $totalReserved / 10',
                      style: TextStyle(color: Color(0xFF2D3480)),
                    ),
                  ],
                ),
              )
            else
              Text(
                'No reservations yet.',
                style: TextStyle(fontSize: 16, color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
