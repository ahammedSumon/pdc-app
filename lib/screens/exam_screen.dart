import 'package:flutter/material.dart';
import '../data/exam_data.dart';
import '../models/exam_model.dart';
import 'result_screen.dart';
import 'dart:async';

class ExamScreen extends StatefulWidget {
  final String subject;
  const ExamScreen({required this.subject, Key? key}) : super(key: key);

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  late List<MCQQuestion> questions;
  int current = 0;
  Map<int, int> answers = {};
  late Timer timer;
  int secondsLeft = 15;

  @override
  void initState() {
    super.initState();
    questions = List<MCQQuestion>.from(questionPool)..shuffle();
    questions = questions.take(5).toList();
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        secondsLeft--;
        if (secondsLeft == 0) {
          t.cancel();
          _submit();
        }
      });
    });
  }

  void _submit() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          questions: questions,
          answers: answers,
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[current];
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.subject} Exam (${secondsLeft}s left)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Q${current + 1}: ${q.question}', style: TextStyle(fontSize: 18)),
            ...List.generate(q.options.length, (optIdx) {
              return RadioListTile<int>(
                value: optIdx,
                groupValue: answers[current],
                onChanged: (val) {
                  setState(() {
                    answers[current] = val!;
                    if (current < questions.length - 1) {
                      current++;
                    } else {
                      timer.cancel();
                      _submit();
                    }
                  });
                },
                title: Text(q.options[optIdx]),
              );
            }),
          ],
        ),
      ),
    );
  }
}