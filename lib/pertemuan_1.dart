import 'package:flutter/material.dart';

// Entry point aplikasi Flutter
// Fungsi main() adalah titik awal eksekusi aplikasi
// runApp() mengambil widget root dan memulai aplikasi Flutter
void main() {
  runApp(const FlutterBasicsDemo());
}

// Root widget yang menginisialisasi MaterialApp dengan tema dan halaman utama
// StatelessWidget karena tidak memerlukan perubahan state internal
// MaterialApp menyediakan konfigurasi dasar seperti tema, judul, dan routing
class FlutterBasicsDemo extends StatelessWidget {
  const FlutterBasicsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Basics Demo', // Judul aplikasi
      theme: ThemeData(primarySwatch: Colors.blue), // Tema default aplikasi
      home: const BasicsHomePage(), // Widget yang ditampilkan saat aplikasi dibuka
    );
  }
}

// Widget halaman utama yang menampilkan berbagai konsep dasar Flutter
// StatefulWidget karena memerlukan perubahan state internal
// Memisahkan widget dan state untuk manajemen state yang lebih baik
class BasicsHomePage extends StatefulWidget {
  const BasicsHomePage({super.key});

  @override
  State<BasicsHomePage> createState() => _BasicsHomePageState();
}

// State class untuk BasicsHomePage
// Menyimpan data dan logika yang dapat berubah selama widget hidup
class _BasicsHomePageState extends State<BasicsHomePage> {
  // ==============================
  // BAGIAN 1: VARIABEL & TIPE DATA
  // ==============================

  // 1.1 Tipe data dasar (primitive types)
  // Contoh penggunaan berbagai tipe data dasar dalam Dart
  String name = "Taufiq";      // String untuk teks
  int age = 21;                // Integer untuk bilangan bulat
  double pi = 3.14;            // Double untuk bilangan desimal
  bool isFlutterFun = true;    // Boolean untuk nilai true/false

  // 1.2 List (Array)
  // Contoh list dengan tipe data String dan Integer
  // List adalah struktur data yang menyimpan kumpulan nilai berurutan
  List<String> hobbies = ['Coding', 'Reading', 'Gaming'];  // List of strings
  List<int> scores = [90, 85, 95];                         // List of integers

  // 1.3 Map (Dictionary/Key-Value Pairs)
  // Map dengan key bertipe String dan value bertipe dynamic (bisa berbagai tipe)
  // Map menyimpan data dalam bentuk pasangan key-value
  Map<String, dynamic> profile = {
    'name': 'Taufiq',
    'age': 21,
    'isStudent': true,
  };

  // 1.4 Deklarasi variabel dengan berbagai modifier
  // Demonstrasi berbagai cara deklarasi variabel di Dart
  var dynamicValue = "Ini var";    // var: tipe data ditentukan saat inisialisasi
  final String university = "Universitas ABC";  // final: nilai tidak bisa diubah setelah diinisialisasi
  static const double TAX_RATE = 0.1;  // const: nilai konstan saat compile-time
  late String lateValue;  // late: inisialisasi ditunda sampai diperlukan

  // ==============================
  // BAGIAN 2: OPERATOR ARITMATIKA
  // ==============================
  // Variabel untuk demonstrasi operasi aritmatika
  int a = 10;  // Operand pertama
  int b = 5;   // Operand kedua

  // ==============================
  // BAGIAN 3: CONTROL FLOW
  // ==============================
  // Fungsi untuk mengecek kategori usia
  // Mendemonstrasikan penggunaan if-else statement
  String checkAge(int age) {
    if (age >= 18) {
      return "Dewasa";
    } else {
      return "Anak-anak";
    }
  }

  // ==============================
  // BAGIAN 4: FUNGSI
  // ==============================
  // Fungsi sederhana untuk menjumlahkan dua angka
  // Mendemonstrasikan deklarasi dan penggunaan fungsi
  int addNumbers(int x, int y) {
    return x + y;
  }

  @override
  // initState dipanggil sekali saat widget pertama kali dibuat
  // Tempat yang tepat untuk inisialisasi state dan subscribe ke streams
  void initState() {
    super.initState();
    // Inisialisasi late variable saat widget pertama kali dibuat
    lateValue = "Nilai Late Diinisialisasi";
  }

  @override
  // build method dipanggil setiap kali widget perlu di-render ulang
  // Mengembalikan hierarki widget yang membentuk UI
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar: Widget yang menampilkan bar di bagian atas layar
      appBar: AppBar(
        title: const Text("Flutter Basics Demo"),
        centerTitle: true,
      ),
      // ListView: Widget scrollable yang menampilkan children secara linear
      // Cocok untuk menampilkan daftar item yang panjang
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Card 1: Demonstrasi Tipe Data Dasar
          // Card memberikan tampilan material design dengan elevasi dan rounded corners
          Card(
            child: ListTile(
              title: const Text("Tipe Data Dasar"),
              subtitle: Text(
                "String: $name\n"
                "Int: $age\n"
                "Double: $pi\n"
                "Bool: $isFlutterFun",
              ),
            ),
          ),

          // Card 2: Demonstrasi List
          // Menampilkan penggunaan List dan method join()
          Card(
            child: Center(
              child: ListTile(
                title: const Text("List"),
                subtitle: Text(
                  "Hobbies: ${hobbies.join(', ')}\n"
                  "Scores: ${scores.join(', ')}",
                ),
              ),
            ),
          ),

          // Card 3: Demonstrasi Map
          // Menampilkan akses ke nilai Map menggunakan key
          Card(
            child: ListTile(
              title: const Text("Map"),
              subtitle: Text(
                "Profile:\n"
                "Name: ${profile['name']}\n"
                "Age: ${profile['age']}\n"
                "Is Student: ${profile['isStudent']}",
              ),
            ),
          ),

          // Card 4: Demonstrasi var, final, const, dan late
          // Menampilkan berbagai jenis deklarasi variabel
          Card(
            child: ListTile(
              title: const Text("var, final, const, late"),
              subtitle: Text(
                "var: $dynamicValue\n"
                "final: $university\n"
                "const: $TAX_RATE\n"
                "late: $lateValue",
              ),
            ),
          ),

          // Card 5: Demonstrasi Operator Aritmatika
          // Menampilkan hasil operasi aritmatika dasar
          Card(
            child: ListTile(
              title: const Text("Operator"),
              subtitle: Text(
                "a = $a, b = $b\n"
                "Penjumlahan: ${a + b}\n"
                "Pengurangan: ${a - b}\n"
                "Perkalian: ${a * b}\n"
                "Pembagian: ${a / b}",
              ),
            ),
          ),

          // Card 6: Demonstrasi Control Flow dengan if-else
          // Menampilkan hasil dari fungsi checkAge()
          Card(
            child: ListTile(
              title: const Text("Control Flow (if-else)"),
              subtitle: Text("Umur $age tahun => ${checkAge(age)}"),
            ),
          ),

          // Card 7: Demonstrasi Looping dengan for
          // Menggunakan List.generate untuk membuat list dengan loop
          Card(
            child: ListTile(
              title: const Text("Looping (for)"),
              subtitle: Text(
                List.generate(5, (i) => "Item ke-${i + 1}").join(", "),
              ),
            ),
          ),

          // Card 8: Demonstrasi Fungsi
          // Menampilkan hasil pemanggilan fungsi addNumbers()
          Card(
            child: ListTile(
              title: const Text("Fungsi"),
              subtitle: Text("Hasil addNumbers(4, 7) = ${addNumbers(4, 7)}"),
            ),
          ),

          // Card 9: Demonstrasi While Loop
          // Menampilkan hasil dari fungsi getWhileLoopResult()
          Card(
            child: ListTile(
              title: const Text("Looping (while)"),
              subtitle: Text(getWhileLoopResult()),
            ),
          ),

          // Card 10: Contoh UI Sederhana
          // Menampilkan penggunaan dasar ListTile dalam Card
          const Card(
            child: ListTile(
              title: Text("Praktek UI"),
              subtitle: Text("Hello, Flutter!"),
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi helper untuk demonstrasi while loop
  // Menghasilkan string yang berisi hasil iterasi loop
  // Menunjukkan penggunaan dasar while loop dan string concatenation
  String getWhileLoopResult() {
    int counter = 0;
    String result = "";
    while (counter < 3) {
      result += "Loop-$counter ";
      counter++;
    }
    return result;
  }
}
