import 'dart:io';

void main() {
  int n;
  do {
    stdout.write('Nhập số nguyên dương > 10: ');
    n = int.parse(stdin.readLineSync()!);
    if (n <= 10) print("Vui lòng nhập số lớn hơn 10!");
  } while (n <= 10);

  // a. Đếm số chữ số
  String chuoiSo = n.toString();
  print('a. Số $n có ${chuoiSo.length} chữ số.');

  // b. Tính tổng các chữ số
  int tong = 0;
  bool coSoLe = false;
  
  for (int i = 0; i < chuoiSo.length; i++) {
    int digit = int.parse(chuoiSo[i]);
    tong += digit;
    
    // Kiểm tra số lẻ cho câu c
    if (digit % 2 != 0) {
      coSoLe = true;
    }
  }
  print('b. Tổng các chữ số là: $tong');

  // c. Kiểm tra có chữ số lẻ
  if (coSoLe) {
    print('c. Số này CÓ chứa chữ số lẻ.');
  } else {
    print('c. Số này KHÔNG chứa chữ số lẻ (toàn số chẵn).');
  }
}