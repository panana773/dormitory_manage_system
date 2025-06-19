import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AccountInfoPage extends StatefulWidget {
  const AccountInfoPage({super.key});

  @override
  State<AccountInfoPage> createState() => _AccountInfoPageState();
}

class _AccountInfoPageState extends State<AccountInfoPage> {
  String name = '없음';
  String studentId = '없음';
  String dormitory = '없음';
  String room = '없음';
  String number = '없음';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _showPasswordStep = false;
  bool _showChangeForm = false;

  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _dormitoryController = TextEditingController();
  final TextEditingController _roomController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadStudentInfo();
  }

  Future<void> _loadStudentInfo() async {
    final user = _auth.currentUser;
    if (user != null) {
      final id = user.email!.split('@')[0];
      final doc = await FirebaseFirestore.instance.collection('students').doc(id).get();
      if (doc.exists) {
        final data = doc.data()!;
        setState(() {
          studentId = id;
          name = data['name'] ?? '없음';
          dormitory = data['dormitory'] ?? '없음';
          room = data['room'] ?? '없음';
          number = data['number'] ?? '없음';
        });

        // 수정 폼에 기본값 넣기
        _studentIdController.text = id;
        _nameController.text = data['name'] ?? '';
        _dormitoryController.text = data['dormitory'] ?? '';
        _roomController.text = data['room'] ?? '';
        _numberController.text = data['number'] ?? '';
      }
    }
  }

  Future<void> _verifyPassword() async {
    try {
      final user = _auth.currentUser;
      final cred = EmailAuthProvider.credential(
        email: user!.email!,
        password: _currentPasswordController.text,
      );
      await user.reauthenticateWithCredential(cred);
      setState(() {
        _showChangeForm = true;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('현재 비밀번호가 일치하지 않습니다.')),
      );
    }
  }

  Future<void> _updateAccountInfo() async {
    final user = _auth.currentUser;
    if (user != null) {
      final id = user.email!.split('@')[0];
      try {
        await FirebaseFirestore.instance.collection('students').doc(id).update({
          'name': _nameController.text,
          'studentId': _studentIdController.text,
          'dormitory': _dormitoryController.text,
          'room': _roomController.text,
          'number': _numberController.text,
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('계정 정보가 성공적으로 수정되었습니다.')),
        );
        setState(() {
          _showPasswordStep = false;
          _showChangeForm = false;
          _loadStudentInfo();
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('계정 정보 수정에 실패했습니다.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('계정 정보'),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _infoRow('이름', name),
            _infoRow('학번', studentId),
            _infoRow('기숙사 동', dormitory),
            _infoRow('호실', room),
            _infoRow('번호', number),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _showPasswordStep = !_showPasswordStep;
                  _showChangeForm = false;
                });
              },
              child: const Text('계정 정보 수정'),
            ),
            if (_showPasswordStep) ...[
              const SizedBox(height: 16),
              TextField(
                controller: _currentPasswordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: '현재 비밀번호'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _verifyPassword,
                child: const Text('확인'),
              ),
            ],
            if (_showChangeForm) ...[
              const SizedBox(height: 16),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: '이름'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _studentIdController,
                decoration: const InputDecoration(labelText: '학번'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _dormitoryController,
                decoration: const InputDecoration(labelText: '기숙사 동'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _roomController,
                decoration: const InputDecoration(labelText: '호실'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _numberController,
                decoration: const InputDecoration(labelText: '번호'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _updateAccountInfo,
                child: const Text('수정하기'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}
