import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text("Halaman Utama", style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // FITUR SNACKBAR
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Halo! Ini adalah SnackBar dari Home."),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
              child: const Text("Tampilkan SnackBar"),
            ),
          ],
        ),
      ),
    );
  }
}