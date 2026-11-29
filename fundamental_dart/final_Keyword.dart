void main(){
  //final keyword => imutable / tidak bisa diubah
  //const final
  //const
  // const String mahasiswa = "beben";
  //final
  final String mahasiswa;

  mahasiswa = "beben";

  print(mahasiswa);

  //null safety
  // ? ! late
  // ? digunakan dia boleh null
  // String? jurusan;
  // late digunakan untuk diisi nanti
  late String jurusan;

  jurusan = "teknik informatika";
  // jurusan = "TI";
  // ! memaksa untuk dijalankan / yakin ada datanya
  print(jurusan.length);


  //perulangan / looping
  //for plus
  for (int no = 1; no <= 5; no++){
    print(no);
  }

  //for minus
  for (int no = 5; no >= 1; no--){
    print(no);
  }

  //while
  int no1 = 1;
  int no2 = 5;
  while(no1 <= no2){
    print(no1);
    no1++;
  }

  // do while
  int no3 = 1;
  int no4 = 5;
  do{
    print(no3);
    no3++;
  }while(no3 <= no4);
}