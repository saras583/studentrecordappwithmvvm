import 'package:studentrecordapplicatiowithmvvm_app/models/student_model.dart';
import 'package:studentrecordapplicatiowithmvvm_app/services/hive_service.dart';

class StudentRepository {
  final HiveService hiveService = HiveService();

  Future<void> addStudent(Student student) async {
    final box = await hiveService.openBox();
    await box.add(student);
  }

  Future<List<Student>> getStudent() async {
    final box = await hiveService.openBox();
    return box.values.toList();
  }

  Future<void> updateStudent(
    int index,
    Student student,
  ) async {
    final box = await hiveService.openBox();

    await box.putAt(
      index,
      student,
    );
  }

  Future<void> deleteStudent(
    int index,
  ) async {
    final box = await hiveService.openBox();

    await box.deleteAt(index);
  }
}