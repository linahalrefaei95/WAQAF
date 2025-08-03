import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'home_screen.dart';

class ParkingPage1 extends StatefulWidget {
  @override
  _ParkingPage1State createState() => _ParkingPage1State();
}

class _ParkingPage1State extends State<ParkingPage1> {
  final List<String> spotNo = [
    "Spot No1",
    "Spot No2",
    "Spot No3",
    "Spot No4",
    "Spot No5",
    "Spot No6",
    "Spot No7",
    "Spot No8",
    "Spot No9",
    "Spot No10",
  ];
  List<bool> isReserved = List.generate(10, (index) => false);
  void initState() {
    super.initState();
    loadReservedSpots();
  }

  void loadReservedSpots() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('reserved')
        .get();
    List<String> reservedSpots = snapshot.docs.map((doc) => doc.id).toList();

    setState(() {
      for (int i = 0; i < spotNo.length; i++) {
        isReserved[i] = reservedSpots.contains(spotNo[i]);
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4E9EC),
      appBar: AppBar(
        title: Text(
          "Parking Page",
          textDirection: TextDirection.rtl,
          style: TextStyle(fontSize: 25, color: Color(0xFFC4E9EC)),
        ),
        backgroundColor: const Color(0XFF2D3480),
        foregroundColor: Color(0xFFC4E9EC),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: spotNo.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (!isReserved[index]) {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return Container(
                        height: 150,
                        padding: EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Are You Sure book ${spotNo[index]}؟",
                              style: TextStyle(fontSize: 18),
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                OutlinedButton(
                                  onPressed: () async {
                                    await FirebaseFirestore.instance
                                        .collection('reserved')
                                        .doc(spotNo[index])
                                        .set({'spot': spotNo[index]});
                                    setState(() {
                                      isReserved[index] = true;
                                    });
                                    Navigator.pop(context);
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => HomeScreen(),
                                      ),
                                    );
                                  },
                                  child: Text("Yes"),
                                ),
                                OutlinedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text("Cancel"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isReserved[index] ? Colors.grey[300] : Colors.white,
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.directions_car, size: 40),
                    SizedBox(height: 8),
                    Text(spotNo[index], style: TextStyle(fontSize: 16)),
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
