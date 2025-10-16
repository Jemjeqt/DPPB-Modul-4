// class Kendaraan {
//   void jalan() {
//     print("Kendaraan sedang berjalan");
//   }
// }

// class Mobil extends Kendaraan {
//   void klakson() {
//     print("Mobil membunyikan klakson: Tin tin!");
//   }
// }

// void main() {
//   var k = Kendaraan();
//   k.jalan();

//   var m = Mobil();
//   m.jalan();
//   m.klakson();
// }

class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!");
  }
}

class Pesawat extends Kendaraan {
  @override
  void jalan() {
    print("Pesawat bergerak di landasan");
  }

  void terbang() {
    print("Pesawat terbang di udara!");
  }
}

void main() {
  print("\n=== Testing Motor ===");
  var motor = Motor();
  motor.jalan();
  motor.bunyiMesin();

  print("\n=== Testing Pesawat ===");
  var pesawat = Pesawat();
  pesawat.jalan();
  pesawat.terbang();
}
