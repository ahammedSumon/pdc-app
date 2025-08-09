import 'package:flutter/material.dart';
import '../data/exam_data.dart';
import 'exam_screen.dart';

class ExamSubjectScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Subjects')),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          return ListTile(
            title: Text(subject),
            trailing: ElevatedButton(
              child: Text('Exam'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExamScreen(subject: subject),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}