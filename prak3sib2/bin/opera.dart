import 'package:prak3sib2/prak3sib2.dart' as prak3sib2;
import 'dart:io';

void main(List<String> arguments) {
  print('Masukkan angka pertama:');
  String? input1 = stdin.readLineSync();
  print('Masukkan angka kedua:');
  String? input2 = stdin.readLineSync();

  if (input1 != null && input2 != null) {
    int num1 = int.parse(input1);
    int num2 = int.parse(input2);
    int sum = num1 + num2;
    print('Hasil penjumlahan: $sum');
  } else {
    print('Input tidak valid.');
  }
}