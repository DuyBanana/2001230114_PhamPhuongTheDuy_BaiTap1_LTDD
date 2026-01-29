import 'dart:io';

void main() {
  // Nhập số lượng
  stdout.write('Nhập số lượng que kem cần mua (>0): ');
  int soLuong = int.parse(stdin.readLineSync()!);

  // Nhập giá tiền
  stdout.write('Nhập giá tiền 1 que: ');
  double giaTien = double.parse(stdin.readLineSync()!);

  double tongTien = soLuong * giaTien;
  double thucTra = 0;

  if (soLuong > 10) {
    // Giảm 10%
    thucTra = tongTien * 0.9;
    print('Bạn được giảm 10%.');
  } else if (soLuong >= 5) {
    // Giảm 5%
    thucTra = tongTien * 0.95;
    print('Bạn được giảm 5%.');
  } else {
    thucTra = tongTien;
    print('Không được giảm giá.');
  }

  print('Tổng tiền phải trả: ${thucTra.toStringAsFixed(0)} VNĐ');
}