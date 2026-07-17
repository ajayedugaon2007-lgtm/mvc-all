import 'package:flutter/material.dart';
import '../controller/student_controller.dart';
import '../model/student_model.dart';

class AddStudentScreen
    extends StatefulWidget {
  const AddStudentScreen({
    super.key,
  });

  @override
  State<AddStudentScreen>
  createState() =>
      _AddStudentScreenState();
}
class _AddStudentScreenState
    extends State<
        AddStudentScreen> {

  final StudentController
  controller =
  StudentController();

  final TextEditingController
  nameController =
  TextEditingController();

  final TextEditingController
  rollNoController =
  TextEditingController();

  final TextEditingController
  classController =
  TextEditingController();

  final TextEditingController
  emailController =
  TextEditingController();

  final TextEditingController
  phoneController =
  TextEditingController();

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(
        0xffF5F7FA,
      ),

      appBar: AppBar(
        centerTitle: true,
        backgroundColor:
        Colors.blue,

        title: const Text(
          "Add Student",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(
          20,
        ),

        child: Container(
          padding:
          const EdgeInsets.all(
            20,
          ),

          decoration:
          BoxDecoration(
            color: Colors.white,

            borderRadius:
            BorderRadius.circular(
              25,
            ),

            boxShadow: const [
              BoxShadow(
                color:
                Colors.black12,
                blurRadius: 10,
                offset:
                Offset(0, 5),
              ),
            ],
          ),

          child: Column(
            children: [

              const CircleAvatar(
                radius: 45,
                backgroundColor:
                Colors.blue,

                child: Icon(
                  Icons.person_add,
                  size: 45,
                  color:
                  Colors.white,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              TextField(
                controller:
                rollNoController,

                decoration:
                InputDecoration(
                  prefixIcon:
                  const Icon(
                    Icons.numbers,
                  ),

                  hintText:
                  "Enter Roll No",

                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      15,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              TextField(
                controller:
                classController,

                decoration:
                InputDecoration(
                  prefixIcon:
                  const Icon(
                    Icons.class_,
                  ),

                  hintText:
                  "Enter Class",

                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      15,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              TextField(
                controller:
                nameController,

                decoration:
                InputDecoration(
                  prefixIcon:
                  const Icon(
                    Icons.person,
                  ),

                  hintText:
                  "Enter Name",

                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      15,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              TextField(
                controller:
                emailController,

                decoration:
                InputDecoration(
                  prefixIcon:
                  const Icon(
                    Icons.email,
                  ),

                  hintText:
                  "Enter Email",

                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      15,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              TextField(
                controller:
                phoneController,

                keyboardType:
                TextInputType.phone,

                decoration:
                InputDecoration(
                  prefixIcon:
                  const Icon(
                    Icons.phone,
                  ),

                  hintText:
                  "Enter Phone",

                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      15,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              SizedBox(
                width:
                double.infinity,
                height: 55,

                child:
                ElevatedButton(
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    Colors.blue,

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius
                          .circular(
                        15,
                      ),
                    ),
                  ),
                  onPressed: () async {
                    await controller.addStudent(
                      StudentModel(
                        studentName:
                        nameController.text,

                        studentRollNo:
                        rollNoController.text,

                        studentClass:
                        classController.text,

                        studentEmail:
                        emailController.text,

                        studentPhone:
                        phoneController.text,
                      ),
                    );

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Student Added Successfully",
                        ),
                      ),
                    );

                    Navigator.pop(context);
                  },

                  child: const Text(
                    "ADD STUDENT",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}