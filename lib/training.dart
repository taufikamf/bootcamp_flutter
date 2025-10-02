import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class AppStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Pertemuan 3 - Profil', home: TestPage());
  }
}

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Halo"), centerTitle: true),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Halaman Profil",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            const SizedBox(height: 10),
            Text("Setyiadi Arimawan", style: AppStyles.heading),
            Text("Flutter Developer", style: AppStyles.heading),
            Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.cyan[200],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 10,
                    children: [Icon(Icons.mail), Text("setyiadi@gmail.com")],
                  ),
                  Row(
                    spacing: 10,
                    children: [Icon(Icons.phone), Text("+62 8763 7736 7736")],
                  ),
                ],
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Tombol Berhasil Ditekan")),
                );
              },
              icon: Icon(Icons.edit),
              label: Text("Edit Profile"),
            ),
          ],
        ),
      ),
    );
  }
}
