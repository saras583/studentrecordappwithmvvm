import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studentrecordapplicatiowithmvvm_app/models/student_model.dart';
import 'package:studentrecordapplicatiowithmvvm_app/viewmodels/student_viewmodel.dart';


class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() =>
      _AddStudentScreenState();
}

class _AddStudentScreenState
    extends State<AddStudentScreen> {

  final nameController =
      TextEditingController();

  final ageController =
      TextEditingController();

  final courseController =
      TextEditingController();
  final subjectcontroller = TextEditingController();

  @override
  void dispose() {

    nameController.dispose();
    ageController.dispose();
    courseController.dispose();

    super.dispose();
  }

  Future<void> saveStudent() async {

    final name =
        nameController.text.trim();

    final age =
        int.tryParse(
          ageController.text,
        ) ?? 0;

    final course =
        courseController.text.trim();
    final subject = subjectcontroller.text.trim();    

    if (name.isEmpty ||
        age == 0 ||
        course.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Fill all fields"),
        ),
      );

      return;
    }

    final student = Student(
      name: name,
      age: age,
      course: course,
      subject: subject
    );

    await context
        .read<StudentViewModel>()
        .addStudent(student);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Add Student"),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller:
                  nameController,
              decoration:
                  const InputDecoration(
                labelText: "Name",
              ),
            ),

            TextField(
              controller:
                  ageController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText: "Age",
              ),
            ),

            TextField(
              controller:
                  courseController,
              decoration:
                  const InputDecoration(
                labelText: "Course",
              ),
            ),
           
            TextField(
              controller:
                  subjectcontroller,
              decoration:
                  const InputDecoration(
                labelText: "subject",
              ),
            ),            

            const SizedBox(
              height: 20,
            ),

            ElevatedButton(
              onPressed:
                  saveStudent,

              child: const Text(
                "Save Student",
              ),
            ),
          ],
        ),
      ),
    );
  }
}