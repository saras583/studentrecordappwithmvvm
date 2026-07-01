import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studentrecordapplicatiowithmvvm_app/models/student_model.dart';
import 'package:studentrecordapplicatiowithmvvm_app/viewmodels/student_viewmodel.dart';


class EditStudentScreen
    extends StatefulWidget {

  final Student student;
  final int index;

  const EditStudentScreen({
    super.key,
    required this.student,
    required this.index,
  });

  @override
  State<EditStudentScreen> createState() =>
      _EditStudentScreenState();
}

class _EditStudentScreenState
    extends State<EditStudentScreen> {

  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController courseController;
  late TextEditingController subjectController;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(
      text: widget.student.name,
    );

    ageController =
        TextEditingController(
      text: widget.student.age.toString(),
    );

    courseController =
        TextEditingController(
      text: widget.student.course,
    );

    subjectController = TextEditingController(text: widget.student.course,);

    
  }

  @override
  void dispose() {

    nameController.dispose();
    ageController.dispose();
    courseController.dispose();
    

    super.dispose();
  }

  Future<void> updateStudent() async {

    final updatedStudent = Student(
      name: nameController.text.trim(),
      age: int.parse(
        ageController.text,
      ),
      course:
          courseController.text.trim(),
          subject:  subjectController.text.trim()
    );

    await context
        .read<StudentViewModel>()
        .updateStudent(
          widget.index,
          updatedStudent,
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Edit Student"),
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
                  courseController,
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
                  updateStudent,

              child: const Text(
                "Update Student",
              ),
            ),
          ],
        ),
      ),
    );
  }
}