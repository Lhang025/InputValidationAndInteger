import 'dart:io';

void main() {
  stdout.write("Enter first number: ");
  int? num1 = int.tryParse(stdin.readLineSync() ?? '');
  if (num1 == null) return print("Invalid number.");

  stdout.write("Enter second number: ");
  int? num2 = int.tryParse(stdin.readLineSync() ?? '');
  if (num2 == null) return print("Invalid number.");

  print("1. Add\n2. Subtract\n3. Multiply\n4. Divide");
  stdout.write("Choose (1-4): ");
  String? choice = stdin.readLineSync();

  switch (choice) {
    case '1': print("Result: ${num1 + num2}"); break;
    case '2': print("Result: ${num1 - num2}"); break;
    case '3': print("Result: ${num1 * num2}"); break;
    case '4': num2 != 0 ? print("Result: ${num1 / num2}") : print("Error: Divide by zero"); break;
    default: print("Invalid choice");
  }
}