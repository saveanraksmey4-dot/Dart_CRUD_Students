import 'dart:io';

import 'student.dart';
import 'student_service.dart';

void main() {
  StudentService service = StudentService();
  while (true) {
    print("Enter 1 : for create new student");
    print("Enter 2 : for get all students");
    print("Enter 3 : for get student by id");
    print("Enter 4 : for update student");
    print("Enter 5 : for delete student");
    print("Enter 6 : for exit");

    stdout.write("Enter number : ");
    int options = int.parse(stdin.readLineSync()!);
    switch (options) {
      case 1:
        stdout.write("Enter name : ");
        String? name = stdin.readLineSync();
        stdout.write("Enter gender : ");
        String? gender = stdin.readLineSync();
        stdout.write("Enter age : ");
        int age = int.parse(stdin.readLineSync()!);

        Student student = Student(name: name!, gender: gender!, age: age);
        service.createStudent(student);
        print("Create successfully.");
        break;
      case 2:
        print("================= List Students =================");
        List<Student>? students = service.getAllStudent();
        if (students == null) {
          print("Student is empty");
        } else {
          for (Student student in students) {
            print(student);
          }
        }
        break;
      case 3:
        stdout.write("Enter student id : ");
        int id = int.parse(stdin.readLineSync()!);
        Student? student = service.getStudentById(id);
        if (student == null) {
          print("Student id = $id is not found.");
        } else {
          print(student);
        }
        break;
      case 4:
        stdout.write("Enter student id : ");
        int id = int.parse(stdin.readLineSync()!);
        stdout.write("Enter new student name : ");
        String? name = stdin.readLineSync();
        stdout.write("Enter new gender : ");
        String? gender = stdin.readLineSync();
        stdout.write("Enter new age : ");
        int age = int.parse(stdin.readLineSync()!);

        Student student = Student(name: name!, gender: gender!, age: age);
        Student? updatedStudent = service.updateStudent(id, student);
        if (updatedStudent == null) {
          print("Student id = $id is not found");
        } else {
          print(updatedStudent);
          print("Update successfully.");
        }
        break;
      case 5:
        stdout.write("Enter student id : ");
        int id = int.parse(stdin.readLineSync()!);
        service.deleteStudent(id);
        break;
      case 6:
        print("Program is exited.");
        return;
      default:
        print("Number = $options undefined");
    }
  }
}
