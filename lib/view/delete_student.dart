import 'package:flutter/material.dart';
import '../controller/student_controller.dart';

class DeleteStudentScreen
    extends StatefulWidget {
  const DeleteStudentScreen({
    super.key,
  });

  @override
  State<DeleteStudentScreen>
  createState() =>
      _DeleteStudentScreenState();
}

class _DeleteStudentScreenState
    extends State<
        DeleteStudentScreen> {

  final TextEditingController
  idController =
  TextEditingController();

  final StudentController
  controller =
  StudentController();

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text(
            "Delete Student"),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
            20),
        child: Column(
          children: [

            TextField(
              controller:
              idController,
              keyboardType:
              TextInputType.number,
              decoration:
              const InputDecoration(
                hintText:
                "Enter Student Id",
                border:
                OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton(
              onPressed:
                  () async {

                int? id =
                int.tryParse(
                  idController
                      .text,
                );

                if (id ==
                    null) {
                  return;
                }

                await controller
                    .deleteStudent(
                  id,
                );

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Student Deleted",
                    ),
                  ),
                );

                idController.clear();
              },
              child:
              const Text(
                "Delete",
              ),
            ),
          ],
        ),
      ),
    );
  }
}