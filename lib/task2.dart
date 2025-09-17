import 'dart:io';

void main() {
  stdout.write('Enter your name: ');
  String? name = stdin.readLineSync();

  stdout.write('Enter your age: ');
  String? ageInput = stdin.readLineSync();
  int age = int.tryParse(ageInput ?? '') ?? -1;

  if (age < 18) {
    print('Sorry $name, you are not eligible to register.');
    return;
  }

  stdout.write('How many numbers do you want to enter? ');
  String? nInput = stdin.readLineSync();
  int n = int.tryParse(nInput ?? '') ?? 0;

  if (n <= 0) {
    print('Invalid number of inputs.');
    return;
  }

  List<int> numbers = [];

  for (int i = 0; i < n; i++) {
    stdout.write('Enter number ${i + 1}: ');
    String? numInput = stdin.readLineSync();
    int num = int.tryParse(numInput ?? '') ?? 0;
    numbers.add(num);
  }

  int sumEven = 0;
  int sumOdd = 0;
  int maxNum = numbers[0];
  int minNum = numbers[0];

  for (var num in numbers) {
    if (num % 2 == 0) {
      sumEven += num;
    } else {
      sumOdd += num;
    }
    if (num > maxNum) maxNum = num;
    if (num < minNum) minNum = num;
  }

  print('\nResults:');
  print('Sum of even numbers: $sumEven');
  print('Sum of odd numbers: $sumOdd');
  print('Largest number entered: $maxNum');
  print('Smallest number entered: $minNum');
}
