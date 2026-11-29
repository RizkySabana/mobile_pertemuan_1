// oop
  // class
class kendaraan {
    String? merk;
    String? nama;
    int? kecepatan;

    //construktor
    kendaraan({this.merk, this.nama, this.kecepatan});

    //method
    maju(int tambahKecepatan){
      kecepatan = kecepatan! + tambahKecepatan;
      // print(kecepatan + tambahKecepatan);
    }

  }

  // inharitance / pewarisan
  class sedan extends kendaraan {
    int? jumlahPintu;
    int? kecepatanMaksimal;

    sedan({String? merk, this.jumlahPintu, this.kecepatanMaksimal}):super(merk: merk);
  }

void main() {
  //instansiasi
  var k1 = kendaraan (merk: "BMW",nama: "civic", kecepatan: 20);

  k1.merk = "Toyota";
  // print(k1.maju(40));
  print(k1.merk);
  print(k1.nama);
  print(k1.kecepatan);

  var k2 = kendaraan (merk: "mitsubishi",nama: "colt",kecepatan: 40);
  var kecepatan = k2.maju(80);
  // print(kecepatan);
  print(k2.merk);
  print(k2.nama);
  print(k2.kecepatan);

  var s1 = sedan(jumlahPintu: 4,kecepatanMaksimal: 120, merk: "honda");
  print("---------");
  print(s1.jumlahPintu);
  print(s1.kecepatanMaksimal);
  print(s1.merk);
}