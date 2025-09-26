

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StudentController {
  List<Map<String, dynamic>> students = [];

  /// Load students from SharedPreferences
  Future<void> loadStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("students");
    if (data != null) {
      students = List<Map<String, dynamic>>.from(jsonDecode(data));
    }
  }

  /// Save students to SharedPreferences
  Future<void> saveStudents() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("students", jsonEncode(students));
  }

  /// Add a new student
  Future<void> addStudent(String name, String roll, String cls) async {
    students.add({
      "name": name,
      "roll": roll,
      "class": cls,
      "isPresent": false,
      "date": null, // date will be set when attendance is marked
    });
    await saveStudents();
  }

  /// Mark attendance
  Future<void> markAttendance(int index, bool value) async {
    students[index]["isPresent"] = value;
    students[index]["date"] = DateTime.now().toIso8601String(); // record actual date
    await saveStudents();
  }
}
