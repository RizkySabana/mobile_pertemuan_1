
void main() {
  // Tipe data dan variabel
  // var
  var mahasiswa = 'Didi';
  var umur = 20;

  print(mahasiswa + " umur = " + umur.toString());

  // String
  String mahasiswaString;
  mahasiswaString = "ipin";

  print(mahasiswaString);

  // Int
  int semester;
  semester = 3;

  print(semester);

  // Double
  double ipk;
  ipk = 3;

  print(ipk);

  // Boolean
  bool benar = true;
  bool salah = false;
  bool tidakbenar = !true;
  bool tidaksalah = !false;

  // List
  List jurusan = [
    "teknik informatika",
    "sistem informasi",
    "DEV",
    semester.toString(),
    ipk.toString()
  ];

  print(jurusan);

  // Map
  Map kelas = {
    "nama": "koko",
    "kelas": "TI 2"
  };

  print(kelas);
  print(kelas["nama"]);
  print(kelas["kelas"]);

  // Operator
  int a, b;
  a = 9;
  b = 7;

  print("a = " + a.toString());
  print("b = " + b.toString());

  print(a + b);
  print(a - b);
  print(a / b);
  print(a * b);
  print(a > b);
  print(a < b);
  print(a >= b);
  print(a <= b);
}
