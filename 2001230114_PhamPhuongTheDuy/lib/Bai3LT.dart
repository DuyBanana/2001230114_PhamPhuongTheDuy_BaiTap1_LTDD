import 'dart:io';
import 'dart:math';

// Hàm kiểm tra số nguyên tố
bool isPrime(int n) {
  if (n < 2) return false;
  for (int i = 2; i <= sqrt(n); i++) {
    if (n % i == 0) return false;
  }
  return true;
}

void main() {
  // Nhập danh sách
  stdout.write('Nhập các số nguyên cách nhau bởi dấu cách: ');
  String input = stdin.readLineSync()!;
  List<int> list = input.trim().split(RegExp(r'\s+')).map(int.parse).toList();

  // a. Xuất danh sách
  print('a. Danh sách vừa nhập: $list');

  // b. Tính tổng
  int sum = list.fold(0, (prev, element) => prev + element);
  print('b. Tổng các phần tử: $sum');

  // c. Xuất số nguyên tố
  var primes = list.where((e) => isPrime(e)).toList();
  print('c. Các số nguyên tố trong danh sách: $primes');

  // d. Tìm kiếm và thêm
  stdout.write('d. Nhập giá trị k bất kỳ: ');
  int k = int.parse(stdin.readLineSync()!);

  int index = list.indexOf(k);
  if (index != -1) {
    print('-> Giá trị $k có trong danh sách tại vị trí (index): $index');
  } else {
    list.insert(0, k);
    print('-> Giá trị $k không có, đã thêm vào đầu. Danh sách mới: $list');
  }
}