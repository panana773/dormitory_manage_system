import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:table_calendar/table_calendar.dart';

class LeaveRequestPage extends StatefulWidget {
  const LeaveRequestPage({super.key});

  @override
  State<LeaveRequestPage> createState() => _LeaveRequestPageState();
}

class _LeaveRequestPageState extends State<LeaveRequestPage> {
  DateTime _selectedDay = DateTime.now();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isAlreadyRequested = false;

  @override
  void initState() {
    super.initState();
    _checkLeaveStatus();
  }

  Future<void> _checkLeaveStatus() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final id = user.email!.split('@')[0];
    final doc = await _firestore
        .collection('leave_requests')
        .doc('${_selectedDay.toIso8601String().split('T')[0]}_$id')
        .get();

    setState(() {
      _isAlreadyRequested = doc.exists;
    });
  }

  Future<void> _submitLeaveRequest() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final id = user.email!.split('@')[0];
    final dateKey = _selectedDay.toIso8601String().split('T')[0];

    await _firestore
        .collection('leave_requests')
        .doc('${dateKey}_$id')
        .set({
      'studentId': id,
      'date': dateKey,
      'timestamp': FieldValue.serverTimestamp(),
    });

    setState(() {
      _isAlreadyRequested = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('외박 신청이 완료되었습니다.')),
    );
  }

  Future<void> _cancelLeaveRequest() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final id = user.email!.split('@')[0];
    final dateKey = _selectedDay.toIso8601String().split('T')[0];

    await _firestore
        .collection('leave_requests')
        .doc('${dateKey}_$id')
        .delete();

    setState(() {
      _isAlreadyRequested = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('외박 신청이 취소되었습니다.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('외박 신청'),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TableCalendar(
            focusedDay: _selectedDay,
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            calendarFormat: CalendarFormat.month,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
              });
              _checkLeaveStatus();
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _isAlreadyRequested ? null : _submitLeaveRequest,
            child: const Text('외박 신청'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _isAlreadyRequested ? _cancelLeaveRequest : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('외박 신청 취소'),
          ),
        ],
      ),
    );
  }
}
