import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:waqaf/WelcomeParkingPage.dart';
import 'package:lottie/lottie.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4E9EC),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset('asset/app/Man_waiting_car.json', height: 300),
              SizedBox(height: 30),

              Icon(Icons.local_parking, size: 100, color: Color(0xFF2D3480)),
              SizedBox(height: 20),
              Text(
                'WAQAF',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3480),
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Smart Parking System',
                style: TextStyle(color: Color(0xFF2D3480)),
              ),
              SizedBox(height: 40),
              ElevatedButton.icon(
                icon: Icon(Icons.login, color: Color(0xFFC4E9EC)),
                label: Text(
                  'Sign in with Google',
                  style: TextStyle(color: Color(0xFFC4E9EC)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2D3480),
                  foregroundColor: Color(0xFFC4E9EC),
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                onPressed: () async {
                  try {
                    final googleUser = await GoogleSignIn(
                      scopes: ['email'],
                    ).signIn();

                    if (googleUser == null) {
                      print('User cancelled the sign-in.');
                      return;
                    }

                    final googleAuth = await googleUser.authentication;

                    final credential = GoogleAuthProvider.credential(
                      accessToken: googleAuth.accessToken,
                      idToken: googleAuth.idToken,
                    );

                    final userCredential = await FirebaseAuth.instance
                        .signInWithCredential(credential);
                    final user = userCredential.user;

                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(user!.uid)
                        .set({
                          'uid': user.uid,
                          'name': user.displayName,
                          'email': user.email,
                          'photoURL': user.photoURL,
                          'lastLogin': FieldValue.serverTimestamp(),
                        }, SetOptions(merge: true));
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login failed. Please try again.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Welcomparkingpage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
