import 'dart:io';
import 'dart:math';

// Abstract class untuk demonstrasi Pewarisan dan Polimorfisme
abstract class TebasStrategy {
  int hitungKayuPotong(List<int> tinggiPohon, int batasX);

  void tampilkanInfo() {
    print("Menggunakan strategi: ${this.runtimeType}");
  }
}

// Concrete class yang mengimplementasikan strategi penebangan
class TebasStandar extends TebasStrategy {
  @override
  int hitungKayuPotong(List<int> tinggiPohon, int batasX) {
    int total = 0;
    for (int tinggi in tinggiPohon) {
      if (tinggi > batasX) {
        total += (tinggi - batasX);
      }
    }
    return total;
  }

  @override
  void tampilkanInfo() {
    print("Menggunakan Strategi Penebangan Standar");
  }
}

// Class untuk merepresentasikan Pohon (Enkapsulasi)
class Pohon {
  int _tinggi;

  Pohon(this._tinggi);

  // Getter (Enkapsulasi)
  int get tinggi => _tinggi;

  // Method untuk menghitung hasil potongan
  int hitungPotongan(int batasX) {
    return _tinggi > batasX ? _tinggi - batasX : 0;
  }
}

// Class untuk koleksi pohon (Komposisi - Asosiasi kuat)
class KebunPohon {
  List<Pohon> _daftarPohon = [];

  KebunPohon(List<int> tinggiPohonList) {
    for (int tinggi in tinggiPohonList) {
      _daftarPohon.add(Pohon(tinggi));
    }
  }

  // Getter
  List<Pohon> get daftarPohon => _daftarPohon;
  int get jumlahPohon => _daftarPohon.length;

  // Method untuk mendapat tinggi maksimum
  int getTinggiMaksimum() {
    if (_daftarPohon.isEmpty) return 0;
    return _daftarPohon.map((p) => p.tinggi).reduce(max);
  }

  // Method untuk mendapat total kayu jika semua ditebang
  int getTotalKayu() {
    return _daftarPohon.map((p) => p.tinggi).reduce((a, b) => a + b);
  }
}

// Class untuk proses penebangan (Agregasi - Asosiasi lemah)
class PenebangPohon {
  KebunPohon _kebun;
  TebasStrategy _strategy;

  PenebangPohon(this._kebun, this._strategy);

  // Method untuk menghitung total kayu hasil potongan
  int hitungTotalKayu(int batasX) {
    int total = 0;
    for (Pohon pohon in _kebun.daftarPohon) {
      total += pohon.hitungPotongan(batasX);
    }
    return total;
  }

  // Method untuk mencari batas tinggi optimal menggunakan Binary Search
  int cariBatasOptimal(int kebutuhanKayu) {
    // Cek apakah mungkin mendapat kayu yang cukup
    if (_kebun.getTotalKayu() < kebutuhanKayu) {
      return -1;
    }

    int kiri = 0;
    int kanan = _kebun.getTinggiMaksimum();
    int hasil = -1;

    // Binary Search untuk mencari batas tertinggi yang memenuhi syarat
    while (kiri <= kanan) {
      int tengah = (kiri + kanan) ~/ 2;
      int kayuDidapat = hitungTotalKayu(tengah);

      if (kayuDidapat >= kebutuhanKayu) {
        hasil = tengah;
        kiri = tengah + 1; // Cari batas yang lebih tinggi
      } else {
        kanan = tengah - 1; // Kayu kurang, turunkan batas
      }
    }

    return hasil;
  }

  // Polimorfisme - method yang menggunakan strategy
  void tampilkanStrategi() {
    _strategy.tampilkanInfo();
  }
}

// Class untuk Input/Output
class IOHandler {
  static List<String> bacaInput() {
    try {
      String? baris1 = stdin.readLineSync();
      String? baris2 = stdin.readLineSync();

      if (baris1 == null || baris2 == null) {
        throw Exception("Input tidak valid");
      }

      return [baris1, baris2];
    } catch (e) {
      print("Error membaca input: $e");
      exit(1);
    }
  }

  static void tampilkanHasil(int hasil) {
    print(hasil);
  }
}

// Main Program
void main() {
  try {
    // Baca input
    List<String> input = IOHandler.bacaInput();

    // Parse baris pertama (N dan M)
    List<String> baris1 = input[0].split(' ');
    int n = int.parse(baris1[0]);
    int m = int.parse(baris1[1]);

    // Parse baris kedua (tinggi pohon-pohon)
    List<int> tinggiPohon = input[1]
        .split(' ')
        .map((s) => int.parse(s.trim()))
        .toList();

    // Validasi input
    if (tinggiPohon.length != n) {
      throw Exception("Jumlah pohon tidak sesuai dengan N");
    }

    // Buat objek-objek (demonstrasi Komposisi dan Agregasi)
    KebunPohon kebun = KebunPohon(tinggiPohon);
    TebasStrategy strategy = TebasStandar();
    PenebangPohon penebang = PenebangPohon(kebun, strategy);

    // Cari batas optimal
    int hasilBatas = penebang.cariBatasOptimal(m);

    // Tampilkan hasil
    IOHandler.tampilkanHasil(hasilBatas);
  } catch (e) {
    print("Error: $e");
    exit(1);
  }
}
