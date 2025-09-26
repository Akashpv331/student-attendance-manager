

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:student_attendance/controllers/st_controller.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:fl_chart/fl_chart.dart';

class AttendanceReportScreen extends StatefulWidget {
  final StudentController controller;

  const AttendanceReportScreen({super.key, required this.controller});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    // filter students of selected date
    final studentsToday = widget.controller.students.where((s) {
      if (s["date"] == null) return false;
      final date = DateTime.tryParse(s["date"]);
      if (date == null) return false;
      return DateFormat("yyyy-MM-dd").format(date) ==
          DateFormat("yyyy-MM-dd").format(_selectedDay);
    }).toList();

    final total = studentsToday.length;
    final present = studentsToday.where((s) => s["isPresent"] == true).length;
    final absent = total - present;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.green,
          title:  Center(child: Text("Attendance Report"))),
        body: Column(
          children: [
            TableCalendar(
              focusedDay: _selectedDay,
              firstDay: DateTime(2020),
              lastDay: DateTime(2100),
              selectedDayPredicate: (day) =>
                  DateFormat("yyyy-MM-dd").format(day) ==
                  DateFormat("yyyy-MM-dd").format(_selectedDay),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                });
              },
            ),
            const SizedBox(height: 20),
            Text("Total Students: $total | Present: $present | Absent: $absent",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
      
            // Show list of students for that day
            Expanded(
              child: ListView.builder(
                itemCount: studentsToday.length,
                itemBuilder: (context, index) {
                  final student = studentsToday[index];
                  return ListTile(
                    title: Text(student["name"]),
                    subtitle: Text("Roll: ${student["roll"]}, Class: ${student["class"]}"),
                    trailing: Text(
                      student["isPresent"] ? "Present" : "Absent",
                      style: TextStyle(
                        color: student["isPresent"] ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
      
            // Bar chart
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  barGroups: [
                    BarChartGroupData(
                      x: 0,
                      barRods: [BarChartRodData(toY: present.toDouble(), color: Colors.green)],
                    ),
                    BarChartGroupData(
                      x: 1,
                      barRods: [BarChartRodData(toY: absent.toDouble(), color: Colors.red)],
                    ),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text("Present");
                            case 1:
                              return const Text("Absent");
                            default:
                              return const Text("");
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
