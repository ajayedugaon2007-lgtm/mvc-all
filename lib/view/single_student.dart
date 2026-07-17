import 'package:flutter/material.dart';
import '../controller/student_controller.dart';
import '../model/student_model.dart';

class SingleStudentScreen
    extends StatefulWidget {
  const SingleStudentScreen({
    super.key,
  });

  @override
  State<SingleStudentScreen>
  createState() =>
      _SingleStudentScreenState();
}

class _SingleStudentScreenState
    extends State<
        SingleStudentScreen> {

  final TextEditingController
  idController =
  TextEditingController();

  final StudentController
  controller =
  StudentController();

  StudentModel? student;

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text(
            "Single Student"),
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
              TextInputType
                  .number,
              decoration:
              const InputDecoration(
                hintText:
                "Enter Student ID",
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

                student =
                await controller
                    .getStudentById(
                  id,
                );

                setState(
                        () {});
              },
              child:
              const Text(
                "Search",
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            if (student !=
                null)
              Card(
                child:
                ListTile(
                  title:
                  Text(
                    student!
                        .studentName ??
                        "",
                  ),
                  subtitle:
                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [

                      Text(
                        student!
                            .studentEmail ??
                            "",
                      ),

                      Text(
                        student!
                            .studentPhone ??
                            "",
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}