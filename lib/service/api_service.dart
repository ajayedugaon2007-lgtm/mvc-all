import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/student_model.dart';

class ApiService {
  static const String baseUrl =
      "https://demo-apis-college.onrender.com/students";

  Future<List<StudentModel>>
  getStudents() async {

    final response =
    await http.get(
      Uri.parse(baseUrl),
    );

    print(response.statusCode);
    print(response.body);

    List data =
    jsonDecode(
      response.body,
    );

    return data
        .map(
          (e) =>
          StudentModel
              .fromJson(e),
    )
        .toList();
  }

  Future<StudentModel>
  getStudentById(int id) async {

    final response =
    await http.get(
      Uri.parse("$baseUrl/$id"),
    );

    return StudentModel.fromJson(
      jsonDecode(response.body),
    );
  }
  Future<void> addStudent(
      StudentModel student) async {

    final response =
    await http.post(
      Uri.parse(baseUrl),

      headers: {
        "Content-Type":
        "application/json",
      },

      body: jsonEncode(
        student.toJson(),
      ),
    );

    print(
        "Status Code : ${response.statusCode}");

    print(
        "Response : ${response.body}");
  }

  Future<void> updateStudent(
      int id,
      StudentModel student) async {

    await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {
        "Content-Type":
        "application/json"
      },
      body:
      jsonEncode(student.toJson()),
    );
  }

  Future<void> deleteStudent(
      int id) async {

    await http.delete(
      Uri.parse("$baseUrl/$id"),
    );
  }
}