import 'package:flutter/material.dart';
import 'package:student_attendance/views/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Student Attendance Manager",
      theme: ThemeData(primarySwatch: Colors.blue),
      home:  SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
