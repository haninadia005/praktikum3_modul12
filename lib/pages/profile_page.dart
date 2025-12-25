import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            SizedBox(height: 20),
            Text("Nama Mahasiswa", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            Text("NIM: 12022xxxx", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}