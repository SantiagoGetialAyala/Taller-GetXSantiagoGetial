import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/student.dart';

class StudentController extends ChangeNotifier {
  final List<Student> _students = [];
  List<Student> get students => _students;

  StudentController() {
    loadStudents();
  }

  void addStudent(String name, int age, String grade) {
    final student = Student(
      id: DateTime.now().toString(),
      name: name,
      age: age,
      grade: grade,
    );
    _students.add(student);
    saveStudents();
    notifyListeners();
  }

  void updateStudent(String id, String newName, int newAge, String newGrade) {
    final index = _students.indexWhere((s) => s.id == id);
    if (index != -1) {
      _students[index].name = newName;
      _students[index].age = newAge;
      _students[index].grade = newGrade;
      saveStudents();
      notifyListeners();
    }
  }

  void removeStudent(String id) {
    _students.removeWhere((s) => s.id == id);
    saveStudents();
    notifyListeners();
  }

  // 🔥 Persistencia con SharedPreferences
  Future<void> saveStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final studentList = _students.map((s) => s.toMap()).toList();
    prefs.setString('students', jsonEncode(studentList));
  }

  Future<void> loadStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('students');
    if (data != null) {
      final List decoded = jsonDecode(data);
      _students.clear();
      _students.addAll(decoded.map((s) => Student.fromMap(s)).toList());
      notifyListeners();
    }
  }
}
