import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeStudent extends StatefulWidget {
  const HomeStudent({super.key});

  @override
  State<HomeStudent> createState() => _HomeStudentState();
}

class _HomeStudentState extends State<HomeStudent> {
  String studentName = '';
  String studentId = '';

  @override
  void initState() {
    super.initState();
    loadStudentData();
  }

  Future<void> loadStudentData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final id = user.email!.split('@')[0]; // 이메일에서 학번 추출
      final doc = await FirebaseFirestore.instance.collection('students').doc(id).get();
      if (doc.exists) {
        setState(() {
          studentId = id; // 로그인된 이메일에서 추출한 학번
          studentName = doc.data()?['name'] ?? '이름 없음';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('학생 홈'),
        backgroundColor: Colors.black87,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.black87,
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  studentName.isNotEmpty ? studentName : '학생 이름',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  studentId.isNotEmpty ? studentId : '학번',
                  style: const TextStyle(color: Colors.blueAccent),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                _buildMenuItem('계정 정보', () {
                  Navigator.pushNamed(context, '/account');
                }),
                _buildMenuItem('기숙사 소개', () {
                  Navigator.pushNamed(context, '/dormitory');
                }),
                _buildMenuItem('기숙사 공지사항', () {
                  Navigator.pushNamed(context, '/notice_check');
                }),
                _buildMenuItem('외박 신청', () {
                  Navigator.pushNamed(context, '/leave');
                }),
                _buildMenuItem('컴퓨터 & 노트북 자습실 신청', () {
                  Navigator.pushNamed(context, '/com_note');
                }),
                _buildMenuItem('문의', () {
                  Navigator.pushNamed(context, '/inquiry');
                }),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                backgroundColor: Colors.grey[200],
              ),
              onPressed: () {
                FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, '/');
              },
              child: const Text(
                'Log Out',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(String title, VoidCallback onTap) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
