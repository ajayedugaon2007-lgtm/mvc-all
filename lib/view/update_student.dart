import 'package:flutter/material.dart';
import '../controller/student_controller.dart';
import '../model/student_model.dart';

class UpdateStudentScreen
    extends StatefulWidget {
  const UpdateStudentScreen({
    super.key,
  });

  @override
  State<UpdateStudentScreen>
  createState() =>
      _UpdateStudentScreenState();
}

class _UpdateStudentScreenState
    extends State<
        UpdateStudentScreen> {

  final idController =
  TextEditingController();

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final phoneController =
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
            "Update Student"),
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
                "Enter Id",
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            TextField(
              controller:
              nameController,
              decoration:
              const InputDecoration(
                hintText:
                "Enter Name",
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            TextField(
              controller:
              emailController,
              decoration:
              const InputDecoration(
                hintText:
                "Enter Email",
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            TextField(
              controller:
              phoneController,
              decoration:
              const InputDecoration(
                hintText:
                "Enter Phone",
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
                  idController.text,
                );

                if (id ==
                    null) {
                  return;
                }

                await controller
                    .updateStudent(
                  id,

                  StudentModel(
                    studentName:
                    nameController
                        .text,

                    studentEmail:
                    emailController
                        .text,

                    studentPhone:
                    phoneController
                        .text,
                  ),
                );

                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Student Updated",
                    ),
                  ),
                );

                Navigator.pop(
                    context);
              },
              child:
              const Text(
                "Update Student",
              ),
            ),
          ],
        ),
      ),
    );
  }
}