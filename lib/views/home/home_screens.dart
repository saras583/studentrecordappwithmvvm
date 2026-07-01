import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:studentrecordapplicatiowithmvvm_app/viewmodels/student_viewmodel.dart';
import 'package:studentrecordapplicatiowithmvvm_app/views/addstudent/add_studentscreen.dart';

import 'package:studentrecordapplicatiowithmvvm_app/views/editstudent/editstudent_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<StudentViewModel>().loadStudents();
    });
  }

  Future<void> _deleteStudent(
    BuildContext context,
    StudentViewModel viewModel,
    int index,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Student'),
          content: const Text(
            'Are you sure you want to delete this student?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await viewModel.deleteStudent(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StudentViewModel>(
      builder: (
        context,
        viewModel,
        child,
      ) {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text(
              "Student Record App",
            ),
          ),

          body: viewModel.students.isEmpty
              ? const Center(
                  child: Text(
                    "No Students Found",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: viewModel.students.length,
                  itemBuilder: (
                    context,
                    index,
                  ) {
                    final student =
                        viewModel.students[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      elevation: 2,
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            student.name[0].toUpperCase(),
                          ),
                        ),

                        title: Text(
                          student.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          "${student.course} | Age: ${student.age}",
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.blue,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditStudentScreen(
                                      student: student,
                                      index: index,
                                    ),
                                  ),
                                );
                              },
                            ),

                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () async {
                                await _deleteStudent(
                                  context,
                                  viewModel,
                                  index,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const AddStudentScreen(),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}