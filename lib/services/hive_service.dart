import 'package:hive/hive.dart';
import 'package:studentrecordapplicatiowithmvvm_app/models/student_model.dart';

class HiveService {
  static const boxName = "student";

  Future<Box<Student>> openBox() async {
    
    return Hive.openBox<Student>(boxName);
  }
}
