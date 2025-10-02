import 'package:flutter/material.dart';

// ================ KONSEP OOP DASAR ================

// Parent class sebagai base class untuk hewan
// Memiliki property name dan method move() yang akan di-override oleh child class
class Animal {
  String name;
  Animal(this.name);

  void move() {
    print("$name bergerak..."); // Default behavior untuk gerakan hewan
  }
}

// -------- POLYMORPHISM: INHERITANCE & METHOD OVERRIDING --------
// Child class Bird mewarisi Animal dan override method move()
// untuk memberikan perilaku spesifik burung (terbang)
class Bird extends Animal {
  Bird(super.name);

  @override
  void move() {
    print("$name terbang di langit.");
  }
}

// Child class Fish mewarisi Animal dan override method move()
// untuk memberikan perilaku spesifik ikan (berenang) 
class Fish extends Animal {
  Fish(super.name);

  @override
  void move() {
    print("$name berenang di air.");
  }
}

// Child class Cat mewarisi Animal dan override method move()
// untuk memberikan perilaku spesifik kucing (berjalan)
class Cat extends Animal {
  Cat(super.name);

  @override
  void move() {
    print("$name berjalan di darat.");
  }
}

// ================ ENCAPSULATION ================
// Class BankAccount mendemonstrasikan encapsulation dengan:
// - Private property (_balance)
// - Getter untuk akses balance
// - Method untuk manipulasi balance (deposit/withdraw)
class BankAccount {
  // Private property hanya bisa diakses dalam class
  double _balance = 0;

  // Getter untuk membaca balance
  double get balance => _balance;

  // Method untuk menambah saldo
  void deposit(double amount) {
    _balance += amount;
  }

  // Method untuk menarik saldo dengan validasi
  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
    } else {
      print("Saldo tidak cukup");
    }
  }
}

// ================ DATA MODEL ================
// Model User untuk menyimpan data pengguna dan daftar task
class User {
  String name;
  int age;
  List<Task> tasks = []; // Relasi one-to-many dengan Task

  User({required this.name, required this.age});

  // Method untuk menambah task baru
  void addTask(Task task) {
    tasks.add(task);
  }
}

// Model Task untuk menyimpan informasi tugas
class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});

  // Method untuk menandai task selesai
  void complete() {
    isDone = true;
  }
}

// ================ MAIN APP ================
// Entry point aplikasi
void main() {
  runApp(const TextFieldExampleApp());
}

// Root widget aplikasi yang menerapkan tema dan routing dasar
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OOP Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

// Widget HomePage sebagai halaman utama aplikasi
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// State untuk HomePage yang mengelola data dan UI
class _HomePageState extends State<HomePage> {
  late User user;
  late BankAccount account;
  late List<Animal> animals;

  @override
  void initState() {
    super.initState();

    // Inisialisasi data User dan Task
    user = User(name: "Taufik", age: 21);
    user.addTask(Task(title: "Belajar Flutter"));
    user.addTask(Task(title: "Membuat UI"));
    user.addTask(Task(title: "Sholat Isha"));

    // Demo encapsulation dengan BankAccount
    account = BankAccount();
    account.deposit(1000);

    // Demo polymorphism dengan berbagai jenis Animal
    animals = [Bird("Elang"), Fish("Ikan Koi"), Cat("Kucing Persia")];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OOP Flutter Demo")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Seksi informasi User
            // Text widget untuk menampilkan info user dengan style khusus
            Text(
              "👤 User: ${user.name}, Umur: ${user.age}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10), // Spacer untuk jarak vertikal

            // Seksi daftar Task dengan checkbox
            const Text(
              "📌 Task List:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            // Spread operator (...) untuk mengubah list menjadi widget children
            ...user.tasks.map(
              (t) => ListTile( // ListTile: Widget untuk menampilkan item dalam list dengan layout standar
                leading: Icon( // Leading: Icon di sebelah kiri
                  t.isDone ? Icons.check_box : Icons.check_box_outline_blank, // Conditional icon berdasarkan status task
                ),
                title: Text(t.title), // Title: Teks utama ListTile
                onTap: () { // Event handler saat ListTile ditekan
                  setState(() {
                    t.complete();
                  });
                },
              ),
            ),

            const Divider(), // Garis pemisah antar seksi

            // Seksi BankAccount untuk demo encapsulation
            Text(
              "💰 Saldo Bank: Rp ${account.balance}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Row( // Row: Layout horizontal untuk button
              children: [
                // ElevatedButton: Button dengan efek elevasi saat ditekan
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      account.deposit(500);
                    });
                  },
                  child: const Text("Deposit 500"),
                ),
                const SizedBox(width: 10), // Spacer horizontal
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      account.withdraw(300);
                    });
                  },
                  child: const Text("Withdraw 300"),
                ),
              ],
            ),

            const Divider(),

            // Seksi Animal untuk demo polymorphism
            const Text(
              "🐾 Animal Movements:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            ...animals.map(
              (a) => ListTile(
                leading: const Icon(Icons.pets), // Icon hewan di sebelah kiri
                title: Text(a.name), // Nama hewan
                subtitle: Text(a.runtimeType.toString()), // Tipe class hewan (Bird/Fish/Cat)
                onTap: () {
                  a.move(); // Memanggil method polymorphic
                  // SnackBar: Widget untuk menampilkan notifikasi sementara di bagian bawah layar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${a.name} sedang bergerak!")),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget untuk menampilkan form login sederhana
class ObscuredTextFieldSample extends StatelessWidget {
  const ObscuredTextFieldSample({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Column(
        children: [
          // TextField: Widget input text dengan border dan label
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(), // Border berbentuk outline
              labelText: 'Username', // Label di atas input
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            obscureText: true, // Password field tersembunyi
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),
        ],
      ),
    );
  }
}

// Widget root untuk demo TextField
class TextFieldExampleApp extends StatelessWidget {
  const TextFieldExampleApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Obscured Textfield')),
        body: const Center(child: ObscuredTextFieldSample()),
      ),
    );
  }
}
