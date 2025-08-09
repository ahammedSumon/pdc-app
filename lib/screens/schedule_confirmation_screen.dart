import 'package:flutter/material.dart';

class ScheduleConfirmationScreen extends StatelessWidget {
  final String mentorName;
  final DateTime scheduledDate;

  const ScheduleConfirmationScreen({
    required this.mentorName,
    required this.scheduledDate,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Session Scheduled'),
        backgroundColor: Colors.blue[800],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 64),
              SizedBox(height: 24),
              Text(
                'Session with $mentorName scheduled!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'Date: ${scheduledDate.day}/${scheduledDate.month}/${scheduledDate.year}',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}