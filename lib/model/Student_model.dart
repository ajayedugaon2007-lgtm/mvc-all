class StudentModel {
  int? studentId;
  String? studentName;
  String? studentRollNo;
  String? studentClass;
  String? studentEmail;
  String? studentPhone;

  StudentModel({
    this.studentId,
    this.studentName,
    this.studentRollNo,
    this.studentClass,
    this.studentEmail,
    this.studentPhone,
  });

  factory StudentModel.fromJson(
      Map<String, dynamic> json) {
    return StudentModel(
      studentId:
      json["student_id"],
      studentName:
      json["student_name"],
      studentRollNo:
      json["student_roll_no"],
      studentClass:
      json["student_class"],
      studentEmail:
      json["student_email"],
      studentPhone:
      json["student_phone"],
    );
  }

  Map<String, dynamic>
  toJson() {
    return {
      "student_name":
      studentName,
      "student_roll_no":
      studentRollNo,
      "student_class":
      studentClass,
      "student_email":
      studentEmail,
      "student_phone":
      studentPhone,
    };
  }
}