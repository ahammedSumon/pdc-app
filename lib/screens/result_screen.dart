import 'package:flutter/material.dart';
import '../models/exam_model.dart';

class ResultScreen extends StatelessWidget {
  final List<MCQQuestion> questions;
  final Map<int, int> answers;

  const ResultScreen({required this.questions, required this.answers, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int correct = 0;
    for (int i = 0; i < questions.length; i++) {
      if (answers[i] == questions[i].correctIndex) correct++;
    }
    return Scaffold(
      appBar: AppBar(title: Text('Result')),
      body: ListView.builder(
        itemCount: questions.length + 1,
        itemBuilder: (context, idx) {
          if (idx == 0) {
            return ListTile(
              title: Text('Score: $correct / ${questions.length}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            );
          }
          final q = questions[idx - 1];
          final userAns = answers[idx - 1];
          return ListTile(
            title: Text(q.question),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...List.generate(q.options.length, (optIdx) {
                  Color? color;
                  if (optIdx == q.correctIndex) color = Colors.green[100];
                  if (userAns == optIdx && userAns != q.correctIndex) color = Colors.red[100];
                  return Container(
                    color: color,
                    child: Text(
                      '${optIdx + 1}. ${q.options[optIdx]}',
                      style: TextStyle(
                        color: optIdx == q.correctIndex
                            ? Colors.green
                            : (userAns == optIdx ? Colors.red : null),
                        fontWeight: optIdx == q.correctIndex ? FontWeight.bold : null,
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}