
import 'package:flutter/material.dart';

class UserDataPage extends StatelessWidget {
  final String name;
  final String mobile;
  final String password;

  const UserDataPage({
    super.key,
    required this.name,
    required this.mobile,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('User Information'),
        backgroundColor: const Color(0xFFEEAB38),
        foregroundColor: const Color(0xFF1F242A),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Icon(
                      Icons.account_circle,
                      size: 80,
                      color: Color(0xFFEEAB38),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Submitted User Data',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1C1C1E),
                      ),
                    ),
                  ),
                  const Divider(height: 30),
                  Text(
                    'Full Name: $name',
                    style: const TextStyle(fontSize: 16, color: Color(0xFF1C1C1E)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Mobile Number: $mobile',
                    style: const TextStyle(fontSize: 16, color: Color(0xFF1C1C1E)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Password: $password',
                    style: const TextStyle(fontSize: 16, color: Color(0xFF1C1C1E)),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEEAB38),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Go Back',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F242A),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


