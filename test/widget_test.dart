// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_pertemuan_1/main.dart';

void main() {
  //tipe data dan variabel
  //var

  var mahasiswa = 'Didi';
  var umur = 20;

  print(mahasiswa + " umur = " + umur.toString());

  //string
  String mahasiswaString;
  mahasiswaString = "ipin";

  print(mahasiswaString);

  //Int
  int semester;
  semester = 3;

  print(semester);

  //double
  double ipk;
  ipk = 3;

  print(ipk);

  //boolean
  bool benar = true;
  bool salah = false;
  bool tidakbenar = !true;
  bool tidaksalah = !false;

  //list
  List jurusan = [
    "teknik informatika", 
    "sistem informasi", 
    "DEV",
    semester.toString(),
    ipk.toString() ];

  print(jurusan);

  //Map
  Map kelas = {
    "nama" : "koko",
    "kelas" : "TI 2"
  };

  print(kelas);
  print(kelas["nama"]);
  print(kelas["kelas"]);

  //OPERATOR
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
