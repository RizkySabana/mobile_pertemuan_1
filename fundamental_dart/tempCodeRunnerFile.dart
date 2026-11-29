// oop
  // class
class kendaraan {
    String? merk;
    String? nama;
    int? harga;

    //construktor
    kendaraan({this.merk, this.nama, this.harga});

    //method
    maju(int kecepatan){
      print(kecepatan.toString() + "km/jam");
    }

  }

  // inharitance / pewarisan
  class sedan extends kendaraan {
    int? jumlahPintu;
    int? kecepatanMaksimal;

    sedan({String?merk this.jumlahPintu, this.kecepatanMaksimal}):super(merk: merk );
  }

void main() {
  //instansiasi
  var k1 = kendaraan (merk: "BMW",nama: "civic", harga: 20);

  print(k1.maju(40));
  print(k1.merk);
  print(k1.nama);
  print(k1.harga);

  var k2 = kendaraan (merk: "mitsubishi",nama: "colt",harga: 40);
  var kecepatan = k2.maju(80);
  print(kecepatan);
  print(k2.merk);
  print(k2.nama);
  print(k2.harga);

  var s1 = sedan(jumlahPintu: 4,kecepatanMaksimal: 120);
  print("---------");
  print(s1.jumlahPintu);
  print(s1.kecepatanMaksimal);
  print(s1.merk);
}