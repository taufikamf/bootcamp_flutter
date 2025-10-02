import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Styling class (agar bisa dipakai berulang)
class AppStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subText = TextStyle(fontSize: 16, color: Colors.grey);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 3 - Profil',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Profil"), centerTitle: true),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Foto Profil
              CircleAvatar(
                radius: 60,
                backgroundImage: const AssetImage('assets/avatar.png'),
                backgroundColor: Colors.red,
              ),

              const SizedBox(height: 20),

              // Nama (pakai class style)
              const Text("Taufik AMF", style: AppStyles.heading),

              const SizedBox(height: 8),

              // Biodata singkat (inline style)
              const Text(
                "Flutter Enthusiast 🚀",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              // Informasi tambahan
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    Row(
                      children: [
                        Icon(Icons.mail, color: Colors.blueAccent),
                        SizedBox(width: 10),
                        Text("taufikabdul354@gmail.com"),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.phone, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("+62 812 3456 7890"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Button
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Edit Profil ditekan")),
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text("Edit Profil"),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
