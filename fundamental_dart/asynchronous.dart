void main() async{


  func1();
  await func4().then((value){
    print(value);
  },
  ).catchError((error){
    print(error);
  });
  func2();
  func3();
  
}

func1 (){
  print("function 1");
}

func2 (){
  print("function 2");
}
func3 (){
  print("function 3");
}

Future<String> func4 (){
  return Future.delayed(Duration(seconds: 2), (){

    // int nilai;

    if(nilai > 50){
      return "Lulus";
    }else {
      return "Tidak Lulus";
    }
    return "Hitung Nilai";
  });
}