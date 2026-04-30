import 'Student.dart';
import 'dart:io';

void main() {

  List<Student> studentList = [];

  bool isAdding = true;

  while (isAdding) {
    Student student = Student();

    stdout.write("\nInput student's id: ");
    String? idInput = stdin.readLineSync();
    if (idInput != null && idInput.isNotEmpty) {
      student.setId(int.parse(idInput));
    }


    stdout.write("Input student's first name: ");
    student.setFirstName(stdin.readLineSync() ?? "");


    stdout.write("Input student's last name: ");
    student.setLastName(stdin.readLineSync() ?? "");


    stdout.write("Input student's gender: ");
    student.gender = stdin.readLineSync();


    stdout.write("Input student's phone: ");
    student.phoneNumber = stdin.readLineSync();

    studentList.add(student);


    stdout.write("\nDo you want to add another student? (y/n): ");
    String? choice = stdin.readLineSync()?.toLowerCase();
    if (choice != 'y') {
      isAdding = false;
    }
  }

  print("\n--- Registered Student List ---");
  print("ID\tName\t\t\tPhone");
  print("-" * 40);

  for (var s in studentList) {
    print("${s.getId()}\t${s.getFirstName()} ${s.getLastName()}\t\t${s.phoneNumber}");
  }
}