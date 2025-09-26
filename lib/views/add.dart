import 'package:flutter/material.dart';
import 'package:student_attendance/controllers/st_controller.dart';

class AddStudentScreen extends StatefulWidget {
  final StudentController controller;

  const AddStudentScreen({super.key, required this.controller});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController rollCtrl = TextEditingController();
  final TextEditingController classCtrl = TextEditingController();

  void saveStudent() async {
    if (nameCtrl.text.isEmpty || rollCtrl.text.isEmpty || classCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    await widget.controller.addStudent(
      nameCtrl.text,
      rollCtrl.text,
      classCtrl.text,
    );

    Navigator.pop(context); 
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.green,
          title:  Center(child: Text("Add Student"))),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: rollCtrl,
                decoration: const InputDecoration(labelText: "Roll Number"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: classCtrl,
                decoration: const InputDecoration(labelText: "Class"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveStudent,
                child:  Text("Save"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
