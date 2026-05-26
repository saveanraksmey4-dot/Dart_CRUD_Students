class Student {
  int? id;
  String name;
  String gender;
  int age;

  Student({this.id, required this.name, required this.gender, required this.age});

  // void display(){}
  @override
  String toString() {
    // TODO: implement toString
    return "id : $id | name : $name | gender : $gender | age : $age";
  }
}