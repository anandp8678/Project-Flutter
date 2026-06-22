import 'package:brototype/widgets/add_student_widget.dart';
import 'package:brototype/widgets/list_student_widget.dart';
import 'package:flutter/material.dart';

class ScreenHome extends StatelessWidget {
  ScreenHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      centerTitle: true,
      title: Text("zzuuiidd"),
      backgroundColor: const Color.fromARGB(255, 9, 189, 202),
    ),
      body: SafeArea(
        child: Column(
          children: [
            AddStudentWidget(),
             Expanded(
              child: ListStudentWidget(),
            )
          ],
        ))
    );
  }
}