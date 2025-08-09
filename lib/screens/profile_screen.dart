import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? user;
  Map<String, dynamic>? userInfo;
  List<Map<String, dynamic>> enrolledCourses = [];
  bool isLoading = true;
  bool isPaying = false;

  @override
  void initState() {
    super.initState();
    user = FirebaseAuth.instance.currentUser;
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    if (user == null) return;
    final userDoc = await FirebaseFirestore.instance.collection('users').doc(user!.uid).get();
    final enrollments = await FirebaseFirestore.instance
        .collection('enrollments')
        .where('userId', isEqualTo: user!.uid)
        .get();
    setState(() {
      userInfo = userDoc.data();
      enrolledCourses = enrollments.docs.map((e) => e.data()).toList();
      isLoading = false;
    });
  }

  double getTotalAmount() {
    double total = 0;
    for (var course in enrolledCourses) {
      final priceStr = (course['coursePrice'] ?? '').replaceAll('৳', '').replaceAll(',', '');
      final price = double.tryParse(priceStr) ?? 0;
      total += price;
    }
    return total;
  }

  Future<void> payForCourses() async {
    setState(() { isPaying = true; });
    final totalAmount = getTotalAmount().toStringAsFixed(0);
    final storeId = dotenv.env['SSL_STORE_ID'] ?? '';
    final storePass = dotenv.env['SSL_STORE_PASS'] ?? '';
    final tranId = DateTime.now().millisecondsSinceEpoch.toString();
    final url = Uri.parse('https://sandbox.sslcommerz.com/gwprocess/v4/api.php');

    final response = await http.post(url, body: {
      'store_id': storeId,
      'store_passwd': storePass,
      'total_amount': totalAmount,
      'currency': 'BDT',
      'tran_id': tranId,
      'success_url': 'https://example.com/success',
      'fail_url': 'https://example.com/fail',
      'cancel_url': 'https://example.com/cancel',
      'cus_name': userInfo?['firstName'] ?? '',
      'cus_email': userInfo?['email'] ?? '',
      'cus_phone': userInfo?['mobile'] ?? '',
      'cus_add1': 'Dhaka',
      'cus_city': 'Dhaka',
      'cus_country': 'Bangladesh',
      'shipping_method': 'NO',
      'product_name': 'Course Enrollment',
      'product_category': 'Education',
      'product_profile': 'general',
    });

    setState(() { isPaying = false; });
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'SUCCESS' && data['GatewayPageURL'] != null) {
        final paymentUrl = data['GatewayPageURL'];
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Proceed to Payment'),
            content: Text('Click below to pay securely via SSLCommerz.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();
                  final uri = Uri.parse(paymentUrl);
                  try {
                    // Use mode: LaunchMode.externalApplication for best compatibility
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not launch payment URL.')),
                    );
                  }
                },
                child: Text('Pay Now'),
              ),
            ],
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Payment initialization failed.')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Payment request failed.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('Profile')),
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: \\${userInfo?['firstName'] ?? ''} \\${userInfo?['lastName'] ?? ''}', style: TextStyle(fontSize: 18)),
            Text('Email: \\${userInfo?['email'] ?? ''}', style: TextStyle(fontSize: 16)),
            Text('Mobile: \\${userInfo?['mobile'] ?? ''}', style: TextStyle(fontSize: 16)),
            SizedBox(height: 24),
            Text('Enrolled Courses:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...enrolledCourses.map((course) => ListTile(
                  title: Text(course['courseTitle'] ?? ''),
                  subtitle: Text('Price: \\${course['coursePrice'] ?? ''}'),
                )),
            SizedBox(height: 24),
            if (enrolledCourses.isNotEmpty)
              Center(
                child: ElevatedButton(
                  onPressed: payForCourses,
                  child: Text('Pay for All Enrolled Courses'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
