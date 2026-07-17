import '../model/student_model.dart';
import '../service/api_service.dart';

class StudentController {
  final ApiService api =
  ApiService();

  Future<List<StudentModel>>
  getStudents() {
    return api.getStudents();
  }

  Future<StudentModel>
  getStudentById(
      int id) {
    return api.getStudentById(id);
  }

  Future<void> addStudent(
      StudentModel student) {
    return api.addStudent(student);
  }

  Future<void> updateStudent(
      int id,
      StudentModel student) {
    return api.updateStudent(
        id, student);
  }

  Future<void> deleteStudent(
      int id) {
    return api.deleteStudent(id);
  }
}