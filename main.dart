// ignore_for_file: avoid_print

import 'dart:io';

void main() {
  // 🔹 Basic Loop Questions

  // 1. Print numbers from 1 to 10 using for loop
  print('1 to 10 using for loop:');
  for (int i = 1; i <= 10; i++) {
    print(i);
  }

  // 2. Print numbers from 10 to 1 using while loop
  print('\n10 to 1 using while loop:');
  int a = 10;
  while (a >= 1) {
    print(a);
    a--;
  }

  // 3. Print even numbers between 1 and 50
  print('\nEven numbers between 1 and 50:');
  for (int i = 1; i <= 50; i++) {
    if (i % 2 == 0) {
      print(i);
    }
  }

  // 4. Print odd numbers between 1 and 50
  print('\nOdd numbers between 1 and 50:');
  for (int i = 1; i <= 50; i++) {
    if (i % 2 != 0) {
      print(i);
    }
  }

  // 5. Sum of numbers from 1 to N
  stdout.write('\nEnter a number N: ');
  int n = int.parse(stdin.readLineSync()!);

  int sum = 0;
  for (int i = 1; i <= n; i++) {
    sum += i;
  }

  print('Sum from 1 to $n = $sum');

  // 🔹 Intermediate Loop Practice

  // 6. Multiplication table
  stdout.write('\nEnter number for multiplication table: ');
  int table = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= 10; i++) {
    print('$table x $i = ${table * i}');
  }

  // 7. Count digits in a number
  stdout.write('\nEnter number to count digits: ');
  int digitNum = int.parse(stdin.readLineSync()!);

  int count = 0;
  int temp1 = digitNum;

  while (temp1 > 0) {
    temp1 ~/= 10;
    count++;
  }

  print('Total digits = $count');

  // 8. Reverse a number
  stdout.write('\nEnter number to reverse: ');
  int reverseNum = int.parse(stdin.readLineSync()!);

  int reverse = 0;
  int temp2 = reverseNum;

  while (temp2 > 0) {
    int digit = temp2 % 10;
    reverse = reverse * 10 + digit;
    temp2 ~/= 10;
  }

  print('Reversed number = $reverse');

  // 9. Palindrome number check
  stdout.write('\nEnter number to check palindrome: ');
  int palindromeNum = int.parse(stdin.readLineSync()!);

  int original = palindromeNum;
  int rev = 0;

  while (palindromeNum > 0) {
    int digit = palindromeNum % 10;
    rev = rev * 10 + digit;
    palindromeNum ~/= 10;
  }

  if (original == rev) {
    print('Palindrome Number');
  } else {
    print('Not a Palindrome Number');
  }

  // 10. Factorial of a number
  stdout.write('\nEnter number for factorial: ');
  int factNum = int.parse(stdin.readLineSync()!);

  int factorial = 1;

  for (int i = 1; i <= factNum; i++) {
    factorial *= i;
  }

  print('Factorial = $factorial');

  // 🔹 Pattern-Based Questions

  // 11. Star pattern increasing
  print('\nIncreasing Star Pattern:');

  for (int i = 1; i <= 5; i++) {
    for (int j = 1; j <= i; j++) {
      stdout.write('*');
    }
    print('');
  }

  // 12. Star pattern decreasing
  print('\nDecreasing Star Pattern:');

  for (int i = 5; i >= 1; i--) {
    for (int j = 1; j <= i; j++) {
      stdout.write('*');
    }
    print('');
  }

  // 13. Number pattern
  print('\nNumber Pattern:');

  for (int i = 1; i <= 4; i++) {
    for (int j = 1; j <= i; j++) {
      stdout.write(j);
    }
    print('');
  }

  // 🔹 Logic Building Questions

  // 14. Largest number in list
  List<int> numbers = [12, 45, 7, 89, 34, 100, 23];

  int largest = numbers[0];

  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] > largest) {
      largest = numbers[i];
    }
  }

  print('\nLargest number = $largest');

  // 15. Count even and odd numbers in array
  List<int> arr = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  int evenCount = 0;
  int oddCount = 0;

  for (int num in arr) {
    if (num % 2 == 0) {
      evenCount++;
    } else {
      oddCount++;
    }
  }

  print('\nEven numbers count = $evenCount');
  print('Odd numbers count = $oddCount');

  // 16. Sum of digits
  stdout.write('\nEnter number to find sum of digits: ');
  int sumDigitNum = int.parse(stdin.readLineSync()!);

  int digitSum = 0;

  while (sumDigitNum > 0) {
    digitSum += sumDigitNum % 10;
    sumDigitNum ~/= 10;
  }

  print('Sum of digits = $digitSum');

  // 17. Prime number check
  stdout.write('\nEnter number to check prime: ');
  int primeNum = int.parse(stdin.readLineSync()!);

  bool isPrime = true;

  if (primeNum <= 1) {
    isPrime = false;
  } else {
    for (int i = 2; i <= primeNum ~/ 2; i++) {
      if (primeNum % i == 0) {
        isPrime = false;
        break;
      }
    }
  }

  if (isPrime) {
    print('Prime Number');
  } else {
    print('Not a Prime Number');
  }

  // 18. Fibonacci series
  stdout.write('\nEnter number of Fibonacci terms: ');
  int fibTerms = int.parse(stdin.readLineSync()!);

  int first = 0;
  int second = 1;

  print('Fibonacci Series:');

  for (int i = 1; i <= fibTerms; i++) {
    print(first);

    int next = first + second;
    first = second;
    second = next;
  }

  // 🔹 While Loop Focused

  // 19. Keep taking input until user enters 0
  print('\nEnter numbers (0 to stop):');

  int input = -1;

  do {
    input = int.parse(stdin.readLineSync()!);
  } while (input != 0);

  print('Loop stopped because user entered 0');

  // 20. Guess the number game
  int secretNumber = 7;
  int guess = -1;

  print('\nGuess the number between 1 and 10');

  while (guess != secretNumber) {
    stdout.write('Enter your guess: ');
    guess = int.parse(stdin.readLineSync()!);

    if (guess == secretNumber) {
      print('Correct Guess!');
    } else {
      print('Wrong Guess, Try Again');
    }
  }

  // 21. Numbers divisible by 3 until 100
  print('\nNumbers divisible by 3 until 100:');

  int num = 1;

  while (num <= 100) {
    if (num % 3 == 0) {
      print(num);
    }
    num++;
  }
}
