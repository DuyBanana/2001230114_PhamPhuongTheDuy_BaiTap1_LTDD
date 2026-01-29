import 'dart:io';
import 'dart:math';

void main() {
  Random rng = Random();
  List<int> list = [];

  // Hàm tạo list ngẫu nhiên
  void taoListMoi() {
    list = List.generate(10, (_) => rng.nextInt(96) + 5);
    print('--> Đã tạo danh sách ngẫu nhiên mới: $list');
  }

  // Tạo lần đầu
  taoListMoi();

  while (true) {
    print('\n----------------- MENU -----------------');
    print('1. Xuất danh sách hiện tại');
    print('2. Tính TBC các số lẻ');
    print('3. Kiểm tra đối xứng');
    print('4. Kiểm tra sắp xếp tăng dần');
    print('5. Tìm phần tử lớn nhất (Max)');
    print('6. Tìm số chẵn lớn nhất');
    print('7. Tìm và xóa phần tử');
    print('8. Tạo lại danh sách ngẫu nhiên mới');
    print('0. Thoát');
    stdout.write('👉 Chọn chức năng: ');

    String? chon = stdin.readLineSync();

    switch (chon) {
      case '1':
        print('Danh sách: $list');
        break;
      case '2':
        var odds = list.where((e) => e.isOdd);
        if (odds.isEmpty) print('Không có số lẻ.');
        else print('TBC số lẻ: ${(odds.reduce((a, b) => a + b) / odds.length).toStringAsFixed(2)}');
        break;
      case '3':
        bool isSym = true;
        for(int i=0; i<list.length; i++) if(list[i] != list[list.length-1-i]) isSym=false;
        print('Đối xứng: ${isSym ? "Có" : "Không"}');
        break;
      case '4':
        bool isSorted = true;
        for (int i = 0; i < list.length - 1; i++) if (list[i] > list[i + 1]) isSorted = false;
        print('Tăng dần: ${isSorted ? "Có" : "Không"}');
        break;
      case '5':
        print('Max: ${list.reduce(max)}');
        break;
      case '6':
        var evens = list.where((e) => e.isEven);
        print(evens.isEmpty ? 'Không có số chẵn' : 'Số chẵn lớn nhất: ${evens.reduce(max)}');
        break;
      case '7':
        stdout.write('Nhập giá trị cần xóa: ');
        int val = int.parse(stdin.readLineSync()!);
        if (list.contains(val)) {
          list.removeWhere((e) => e == val);
          print('Đã xóa $val. List còn: $list');
        } else {
          print('Không tìm thấy $val trong list.');
        }
        break;
      case '8':
        taoListMoi();
        break;
      case '0':
        exit(0);
      default:
        print('Sai chức năng!');
    }
  }
}