import 'package:flutter/material.dart';
import 'package:waqaf/ParkingPage1.dart';

class Welcomparkingpage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4E9EC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D3480),
        title: Text('WAQAF', style: TextStyle(fontSize: 25)),
        foregroundColor: Color(0xFFC4E9EC),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 300),
              child: Image.asset('asset/app/rehab.png', height: 350),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 8, bottom: 200),
              child: Text(
                "Book Parking",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: const Color(0XFF2D3480),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 8, bottom: 250),
              child: Text(
                "With Waqaf,you can now book your parking spot online-completely free during the trial period",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: const Color.fromARGB(255, 63, 97, 114),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: Padding(
              padding: EdgeInsets.only(bottom: 40, left: 20, right: 20),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ParkingPage1()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(15),
                  backgroundColor: const Color(0XFF2D3480),
                ),
                child: Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
