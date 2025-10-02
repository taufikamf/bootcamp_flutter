import 'package:flutter/material.dart';

// -------------------
// KELAS DASAR DAN ANTARMUKA
// -------------------
abstract class Displayable {
  void tampilkanInfo();
  String getInfoTerformat();
}

// -------------------
// ENUM - ENUMERASI
// -------------------
enum PeranUser {
  user('Pengguna'),
  admin('Administrator'),
  moderator('Moderator');

  const PeranUser(this.namaPeran);
  final String namaPeran;
}

enum StatusTugas {
  pending('Menunggu'),
  sedangDikerjakan('Sedang Dikerjakan'),
  selesai('Selesai'),
  dibatalkan('Dibatalkan');

  const StatusTugas(this.namaStatus);
  final String namaStatus;
}

// -------------------
// KELAS & OBJEK - ENCAPSULATION
// -------------------
class User implements Displayable {
  final String jenis = "Anomali";
  final String _nama; // Properti private dengan getter
  final String _email; // Properti private dengan getter
  final DateTime _tanggalDibuat;

  // Constructor dengan validasi
  User({required String nama, required String email})
    : _nama = nama.trim(),
      _email = email.toLowerCase().trim(),
      _tanggalDibuat = DateTime.now() {
    if (_nama.isEmpty) throw ArgumentError('Nama tidak boleh kosong');
    if (!_email.contains('@')) throw ArgumentError('Format email tidak valid');
  }

  // Getter untuk akses data (Encapsulation)
  String get nama => _nama;
  String get email => _email;
  DateTime get tanggalDibuat => _tanggalDibuat;

  // Method untuk menampilkan info
  @override
  void tampilkanInfo() {
    print(getInfoTerformat());
  }

  @override
  String getInfoTerformat() {
    return "Pengguna: $_nama, Email: $_email";
  }

  // Override operator untuk perbandingan
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          _email == other._email;

  @override
  int get hashCode => _email.hashCode;

  @override
  String toString() => 'User{nama: $_nama, email: $_email}';
}

// -------------------
// INHERITANCE - PEWARISAN
// -------------------
class Admin extends User {
  final PeranUser _peran;
  final List<String> _izin;

  Admin({
    required super.nama,
    required super.email,
    PeranUser peran = PeranUser.admin,
    List<String>? izin,
  }) : _peran = peran,
       _izin = izin ?? ['baca', 'tulis'];

  // Getter untuk akses data
  PeranUser get peran => _peran;
  List<String> get izin => List.unmodifiable(_izin);

  // Method Override - Menimpa method dari parent class
  @override
  String getInfoTerformat() {
    return "Admin: $nama, Email: $email, Peran: ${_peran.namaPeran}";
  }

  // Method tambahan khusus untuk Admin
  void tambahIzin(String izinBaru) {
    if (!_izin.contains(izinBaru)) {
      _izin.add(izinBaru);
    }
  }

  bool punyaIzin(String izin) => _izin.contains(izin);
}

// -------------------
// TUGAS - KELAS SEDERHANA
// -------------------
class Tugas {
  final String _id;
  String _judul;
  StatusTugas _status;
  final DateTime _tanggalDibuat;
  User? _ditugaskanKe;

  // Constructor - Pembuat objek
  Tugas({required String judul, User? ditugaskanKe})
    : _id = DateTime.now().millisecondsSinceEpoch.toString(),
      _judul = judul.trim(),
      _status = StatusTugas.pending,
      _tanggalDibuat = DateTime.now(),
      _ditugaskanKe = ditugaskanKe {
    if (_judul.isEmpty) throw ArgumentError('Judul tidak boleh kosong');
  }

  // Getter - untuk membaca data (Read-only)
  String get id => _id;
  String get judul => _judul;
  StatusTugas get status => _status;
  DateTime get tanggalDibuat => _tanggalDibuat;
  User? get ditugaskanKe => _ditugaskanKe;
  bool get sudahSelesai => _status == StatusTugas.selesai;

  // Setter - untuk mengubah data dengan validasi
  set judul(String judulBaru) {
    if (judulBaru.trim().isEmpty)
      throw ArgumentError('Judul tidak boleh kosong');
    _judul = judulBaru.trim();
  }

  // Method - fungsi untuk mengubah status
  void mulaiKerjakan() {
    if (_status == StatusTugas.pending) {
      _status = StatusTugas.sedangDikerjakan;
    }
  }

  void tandaiSelesai() {
    _status = StatusTugas.selesai;
  }

  void tugaskanKe(User user) {
    _ditugaskanKe = user;
  }

  void batalkan() {
    _status = StatusTugas.dibatalkan;
  }

  @override
  String toString() {
    return 'Tugas{id: $_id, judul: $_judul, status: ${_status.namaStatus}}';
  }
}

// -------------------
// PABRIK TUGAS - FACTORY PATTERN SEDERHANA
// -------------------
class PabrikTugas {
  // Method static untuk membuat tugas dengan user
  static Tugas buatTugasUser(String judul, User user) {
    return Tugas(judul: judul, ditugaskanKe: user);
  }

  // Method static untuk membuat tugas cepat
  static Tugas buatTugasCepat(String judul) {
    return Tugas(judul: judul);
  }

  // Method static untuk membuat tugas default
  static List<Tugas> buatTugasDefault() {
    return [
      Tugas(judul: "Belajar Flutter OOP"),
      Tugas(judul: "Membuat UI Komponen"),
      Tugas(judul: "Implementasi State Management"),
      Tugas(judul: "Review Kualitas Kode"),
    ];
  }
}

// -------------------
// MIXIN - UNTUK BERBAGI KODE
// -------------------
mixin BisaLog {
  void log(String pesan) {
    print('[${DateTime.now()}] $runtimeType: $pesan');
  }
}

// Manager untuk mengelola daftar tugas
class ManagerTugas with BisaLog {
  final List<Tugas> _daftarTugas = [];

  // Getter untuk akses read-only ke daftar tugas
  List<Tugas> get daftarTugas => List.unmodifiable(_daftarTugas);

  // Method untuk menambah tugas
  void tambahTugas(Tugas tugas) {
    _daftarTugas.add(tugas);
    log('Tugas ditambahkan: ${tugas.judul}');
  }

  // Method untuk menghapus tugas
  void hapusTugas(String idTugas) {
    _daftarTugas.removeWhere((tugas) => tugas.id == idTugas);
    log('Tugas dihapus: $idTugas');
  }

  // Method untuk mendapatkan tugas berdasarkan status
  List<Tugas> getTugasByStatus(StatusTugas status) {
    return _daftarTugas.where((tugas) => tugas.status == status).toList();
  }

  // Getter untuk menghitung jumlah tugas selesai
  int get jumlahTugasSelesai =>
      _daftarTugas.where((tugas) => tugas.sudahSelesai).length;
}

// -------------------
// APLIKASI FLUTTER - CONTOH SEDERHANA OOP
// -------------------
void main() {
  runApp(const AplikasiSaya());
}

class AplikasiSaya extends StatelessWidget {
  const AplikasiSaya({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh OOP Sederhana di Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HalamanDemoOOP(),
    );
  }
}

class HalamanDemoOOP extends StatefulWidget {
  const HalamanDemoOOP({super.key});

  @override
  State<HalamanDemoOOP> createState() => _HalamanDemoOOPState();
}

class _HalamanDemoOOPState extends State<HalamanDemoOOP> with BisaLog {
  // Menggunakan konsep OOP sederhana
  late final ManagerTugas _managerTugas;
  late final User _userSaatIni;
  late final Admin _userAdmin;
  final TextEditingController _controllerTugas = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Inisialisasi objek menggunakan konsep OOP sederhana
    _userSaatIni = User(nama: "Budi Santoso", email: "budi@contoh.com");
    _userAdmin = Admin(
      nama: "Siti Admin",
      email: "siti@admin.com",
      peran: PeranUser.admin,
      izin: ['baca', 'tulis', 'hapus'],
    );

    // Inisialisasi ManagerTugas dengan tugas default
    _managerTugas = ManagerTugas();
    for (final tugas in PabrikTugas.buatTugasDefault()) {
      _managerTugas.tambahTugas(tugas);
    }

    log('Aplikasi dimulai dengan ${_managerTugas.daftarTugas.length} tugas');
  }

  @override
  void dispose() {
    _controllerTugas.dispose();
    super.dispose();
  }

  void _tambahTugasBaru() {
    final judul = _controllerTugas.text.trim();
    if (judul.isNotEmpty) {
      final tugas = PabrikTugas.buatTugasUser(judul, _userSaatIni);
      setState(() {
        _managerTugas.tambahTugas(tugas);
        _controllerTugas.clear();
      });

      // Tampilkan snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tugas "${tugas.judul}" ditambahkan!')),
      );
    }
  }

  void _ubahStatusTugas(Tugas tugas) {
    setState(() {
      switch (tugas.status) {
        case StatusTugas.pending:
          tugas.mulaiKerjakan();
          break;
        case StatusTugas.sedangDikerjakan:
          tugas.tandaiSelesai();
          break;
        case StatusTugas.selesai:
          // Sudah selesai, tidak perlu diubah
          break;
        case StatusTugas.dibatalkan:
          // Tugas dibatalkan tidak bisa diubah
          break;
      }
    });
  }

  Color _getWarnaStatus(StatusTugas status) {
    switch (status) {
      case StatusTugas.pending:
        return Colors.grey;
      case StatusTugas.sedangDikerjakan:
        return Colors.orange;
      case StatusTugas.selesai:
        return Colors.green;
      case StatusTugas.dibatalkan:
        return Colors.red;
    }
  }

  IconData _getIkonStatus(StatusTugas status) {
    switch (status) {
      case StatusTugas.pending:
        return Icons.radio_button_unchecked;
      case StatusTugas.sedangDikerjakan:
        return Icons.pending;
      case StatusTugas.selesai:
        return Icons.check_circle;
      case StatusTugas.dibatalkan:
        return Icons.cancel;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Demo OOP Sederhana di Flutter"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian Info User
            _buatSeksiInfoUser(),
            const SizedBox(height: 20),

            // Statistik Tugas
            _buatStatistikTugas(),
            const SizedBox(height: 20),

            // Bagian Tambah Tugas
            _buatSeksiTambahTugas(),
            const SizedBox(height: 20),

            // Daftar Tugas
            const Text(
              "Daftar Tugas:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            Expanded(child: _buatDaftarTugas()),
          ],
        ),
      ),
    );
  }

  // Method untuk membuat seksi informasi user
  Widget _buatSeksiInfoUser() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Informasi Pengguna:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text("User Saat Ini: ${_userSaatIni.getInfoTerformat()}"),
            Text("User Admin: ${_userAdmin.getInfoTerformat()}"),
            Text("Izin Admin: ${_userAdmin.izin.join(', ')}"),
          ],
        ),
      ),
    );
  }

  // Method untuk membuat statistik tugas
  Widget _buatStatistikTugas() {
    final totalTugas = _managerTugas.daftarTugas.length;
    final tugasSelesai = _managerTugas.jumlahTugasSelesai;
    final tugasPending = _managerTugas
        .getTugasByStatus(StatusTugas.pending)
        .length;
    final tugasSedangDikerjakan = _managerTugas
        .getTugasByStatus(StatusTugas.sedangDikerjakan)
        .length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buatItemStatistik("Total", totalTugas, Colors.blue),
            _buatItemStatistik("Selesai", tugasSelesai, Colors.green),
            _buatItemStatistik("Menunggu", tugasPending, Colors.grey),
            _buatItemStatistik(
              "Dikerjakan",
              tugasSedangDikerjakan,
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  // Method untuk membuat item statistik
  Widget _buatItemStatistik(String label, int jumlah, Color warna) {
    return Column(
      children: [
        Text(
          jumlah.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: warna,
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  // Method untuk membuat seksi tambah tugas
  Widget _buatSeksiTambahTugas() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controllerTugas,
                decoration: const InputDecoration(
                  hintText: "Masukkan tugas baru...",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _tambahTugasBaru(),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _tambahTugasBaru,
              child: const Text("Tambah Tugas"),
            ),
          ],
        ),
      ),
    );
  }

  // Method untuk membuat daftar tugas
  Widget _buatDaftarTugas() {
    return ListView.builder(
      itemCount: _managerTugas.daftarTugas.length,
      itemBuilder: (context, index) {
        final tugas = _managerTugas.daftarTugas[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            title: Text(
              tugas.judul,
              style: TextStyle(
                decoration: tugas.sudahSelesai
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Status: ${tugas.status.namaStatus}"),
                if (tugas.ditugaskanKe != null)
                  Text("Ditugaskan ke: ${tugas.ditugaskanKe!.nama}"),
              ],
            ),
            trailing: Icon(
              _getIkonStatus(tugas.status),
              color: _getWarnaStatus(tugas.status),
            ),
            onTap: () => _ubahStatusTugas(tugas),
            onLongPress: () {
              // Contoh polymorphism dan izin admin
              if (_userAdmin.punyaIzin('hapus')) {
                setState(() {
                  _managerTugas.hapusTugas(tugas.id);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tugas "${tugas.judul}" dihapus!')),
                );
              }
            },
          ),
        );
      },
    );
  }
}
