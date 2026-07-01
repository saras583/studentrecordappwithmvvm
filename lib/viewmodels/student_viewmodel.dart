import 'package:flutter/material.dart';

import '../models/student_model.dart';
import '../repositories/student_repository.dart';

class StudentViewModel extends ChangeNotifier {
  final StudentRepository repository =
      StudentRepository();

  List<Student> students = [];

  Future<void> loadStudents() async {
    students =
        await repository.getStudent();

    notifyListeners();
  }

  Future<void> addStudent(
    Student student,
  ) async {
    await repository.addStudent(student);

    await loadStudents();
  }

  Future<void> updateStudent(
    int index,
    Student student,
  ) async {
    await repository.updateStudent(
      index,
      student,
    );

    await loadStudents();
  }

  Future<void> deleteStudent(
    int index,
  ) async {
    await repository.deleteStudent(
      index,
    );

    await loadStudents();
  }
}