


import 'package:flutter/material.dart';
import 'package:student_attendance/controllers/st_controller.dart';
import 'package:student_attendance/views/add.dart';
import 'package:student_attendance/views/report.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StudentController controller = StudentController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    await controller.loadStudents();
    setState(() => isLoading = false);
  }

  void showAttendanceSnackBar(String name, bool status) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Attendance marked: $name (${status ? "Present" : "Absent"})",
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Center(child: Text("Student Attendance")),
          actions: [
            IconButton(
              icon:  Icon(Icons.bar_chart),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AttendanceReportScreen(controller: controller),
                  ),
                );
              },
            )
          ],
        ),
        body: controller.students.isEmpty
            ? const Center(child: Text("No students added yet."))
            : ListView.builder(
                itemCount: controller.students.length,
                itemBuilder: (context, index) {
                  final student = controller.students[index];
                  return Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Card(
                      color: Colors.black,
                      child: ListTile(
                        title: Text(student["name"], style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          "Roll: ${student["roll"]}, Class: ${student["class"]}",
                          style: const TextStyle(color: Colors.white),
                        ),
                        trailing: Checkbox(
                          value: student["isPresent"],
                          onChanged: (value) async {
                            await controller.markAttendance(index, value!);
                            setState(() {});
                            showAttendanceSnackBar(student["name"], value);
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddStudentScreen(controller: controller),
              ),
            );
            setState(() {}); 
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
