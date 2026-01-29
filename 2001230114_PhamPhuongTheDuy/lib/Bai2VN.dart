import 'dart:io';

void main() {

  stdout.write('a. Nhập vào một chuỗi: ');
  String input = stdin.readLineSync()!;
  print('Chuỗi vừa nhập: "$input"');

  int vowelCount = 0;
  String vowels = "uueoaiUEOAI"; 
  for (int i = 0; i < input.length; i++) {
    if (vowels.contains(input[i])) {
      vowelCount++;
    }
  }
  print('b. Số kí tự nguyên âm (u, e, o, a, i): $vowelCount');

  List<String> words = input.trim().split(RegExp(r'\s+'));

  int wordCount = (input.trim().isEmpty) ? 0 : words.length;
  print('c. Số từ trong chuỗi: $wordCount');

  String reversedInput = input.split('').reversed.join('');
  if (input == reversedInput) {
    print('d. Chuỗi này là chuỗi đối xứng.');
  } else {
    print('d. Chuỗi này KHÔNG đối xứng.');
  }

  if (wordCount > 0) {
    String reversedWordsString = words.reversed.join(' ');
    print('e. Chuỗi đảo ngược từ: "$reversedWordsString"');
  } else {
    print('e. Chuỗi rỗng, không thể đảo từ.');
  }
}