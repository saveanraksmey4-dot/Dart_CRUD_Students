import 'student.dart';

class StudentService {
  List<Student> students = [];
  int incrementId = 1;

  // method create
  Student createStudent(Student student) {
    student.id = incrementId;
    students.add(student);
    incrementId++;
    return student;
  }

  // method for retrive data
  List<Student>? getAllStudent() {
    if (students.isEmpty) {
      return null;
    }
    return students;
  }

  // get student by id
  Student? getStudentById(int id) {
    for (Student student in students) {
      if (student.id == id) {
        return student;
      }
    }
    return null;
  }

  // update
  Student? updateStudent(int id, Student student) {
    for (Student stu in students) {
      if (stu.id == id) {
        stu.name = student.name;
        stu.gender = student.gender;
        stu.age = student.age;
        return stu;
      }
    }

    return null;
  }

  // delete
  void deleteStudent(int id) {
    students.removeWhere((student) => student.id == id);
    print("Delete successfully.");
  }
}
