class Student {
  final String id;
  String name;
  int age;
  String grade;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.grade,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'grade': grade,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      grade: map['grade'],
    );
  }
}
