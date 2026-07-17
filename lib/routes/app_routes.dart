import 'package:flutter/material.dart';
import '../view/add_student.dart';
import '../view/all_student.dart';
import '../view/delete_student.dart';
import '../view/home_Screen.dart';
import '../view/single_student.dart';
import '../view/update_student.dart';
import 'app_routes_name.dart';

class AppPages {
  static Map<String, WidgetBuilder>
  routes = {

    AppRoutes.home:
        (context) =>
    const HomeScreen(),

    AppRoutes.all:
        (context) =>
    const AllStudentScreen(),

    AppRoutes.single:
        (context) =>
    const SingleStudentScreen(),

    AppRoutes.add:
        (context) =>
    const AddStudentScreen(),

    AppRoutes.update:
        (context) =>
    const UpdateStudentScreen(),

    AppRoutes.delete:
        (context) =>
    const DeleteStudentScreen(),
  };
}