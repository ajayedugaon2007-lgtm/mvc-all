import 'package:flutter/material.dart';
import '../controller/student_controller.dart';
import '../model/student_model.dart';
import '../utils/app_colors.dart';

class AllStudentScreen extends StatefulWidget {
  const AllStudentScreen({super.key});

  @override
  State<AllStudentScreen> createState() =>
      _AllStudentScreenState();
}

class _AllStudentScreenState
    extends State<AllStudentScreen> {

  StudentController controller =
  StudentController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "All Students",
        ),
      ),
      body: FutureBuilder<
          List<StudentModel>>(
        future:
        controller.getStudents(),

        builder:
            (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return const Center(
              child:
              Text("No Students Found"),
            );
          }

          List<StudentModel> data =
          snapshot.data!;

          return ListView.builder(
            padding:
            const EdgeInsets.all(
              15,
            ),

            itemCount:
            data.length,

            itemBuilder:
                (context, index) {

              final student =
              data[index];

              return Container(
                margin:
                const EdgeInsets.only(
                  bottom: 15,
                ),

                decoration:
                BoxDecoration(
                  color:
                  Colors.white,

                  borderRadius:
                  BorderRadius
                      .circular(
                    20,
                  ),

                  boxShadow: const [
                    BoxShadow(
                      color:
                      Colors.black12,
                      blurRadius:
                      10,
                      offset:
                      Offset(
                        0,
                        5,
                      ),
                    ),
                  ],
                ),

                child: Padding(
                  padding:
                  const EdgeInsets
                      .all(
                    15,
                  ),

                  child: Column(
                    children: [

                      Row(
                        children: [

                          CircleAvatar(
                            radius:
                            30,

                            backgroundColor:
                            AppColors
                                .primary,

                            child:
                            Text(
                              student.studentId
                                  ?.toString() ??
                                  "",

                              style:
                              const TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(
                            width:
                            15,
                          ),

                          Expanded(
                            child:
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Text(
                                  student.studentName ??
                                      "",

                                  style:
                                  const TextStyle(
                                    fontSize:
                                    20,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(
                                  height:
                                  5,
                                ),

                                Text(
                                  "Student ID : ${student.studentId}",
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),

                      const Divider(),

                      Row(
                        children: [

                          const Icon(
                            Icons.email,
                            color:
                            Colors.blue,
                          ),

                          const SizedBox(
                            width:
                            10,
                          ),

                          Expanded(
                            child:
                            Text(
                              student.studentEmail ??
                                  "",
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height:
                        12,
                      ),

                      Row(
                        children: [

                          const Icon(
                            Icons.phone,
                            color:
                            Colors.green,
                          ),

                          const SizedBox(
                            width:
                            10,
                          ),

                          Text(
                            student.studentPhone ??
                                "",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

    );

  }
}