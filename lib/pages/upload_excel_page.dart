import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';
import 'package:excel/excel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadExcelPage extends StatefulWidget {
  const UploadExcelPage({super.key});

  @override
  State<UploadExcelPage> createState() => _UploadExcelPageState();
}

class _UploadExcelPageState extends State<UploadExcelPage> {
  List<Map<String, String>> studentAccounts = [];
  bool isUploading = false;
  String statusMessage = '';

  Future<void> pickExcelFile() async {
    const XTypeGroup typeGroup = XTypeGroup(
      label: 'Excel',
      extensions: ['xlsx'],
    );

    final XFile? file = await openFile(acceptedTypeGroups: [typeGroup]);

    if (file != null) {
      final bytes = await file.readAsBytes();
      final excel = Excel.decodeBytes(bytes);

      List<Map<String, String>> parsedAccounts = [];

      for (var table in excel.tables.keys) {
        final sheet = excel.tables[table]!;
        for (var row = 2; row < sheet.maxRows; row++) {
          // 2학년
          final id2 = sheet.row(row)[1]?.value.toString();
          final name2 = sheet.row(row)[2]?.value.toString();
          final dong2 = sheet.row(row)[4]?.value.toString();
          final hosil2 = sheet.row(row)[5]?.value.toString();
          final no2 = sheet.row(row)[6]?.value.toString();

          if (id2 != null && name2 != null && dong2 != null && hosil2 != null && no2 != null) {
            parsedAccounts.add({
              'name': name2,
              'studentId': id2,
              'room': '$dong2-$hosil2-$no2',
              'password': id2,
            });
          }

          // 3학년
          final id3 = sheet.row(row)[9]?.value.toString();
          final name3 = sheet.row(row)[10]?.value.toString();
          final dong3 = sheet.row(row)[12]?.value.toString();
          final hosil3 = sheet.row(row)[13]?.value.toString();
          final no3 = sheet.row(row)[14]?.value.toString();

          if (id3 != null && name3 != null && dong3 != null && hosil3 != null && no3 != null) {
            parsedAccounts.add({
              'name': name3,
              'studentId': id3,
              'room': '$dong3-$hosil3-$no3',
              'password': id3,
            });
          }
        }
      }

      setState(() {
        studentAccounts = parsedAccounts;
        statusMessage = '✔ 파일 불러오기 성공 (${studentAccounts.length}명)';
      });
    }
  }

  Future<void> uploadToFirebase() async {
    setState(() {
      isUploading = true;
      statusMessage = '업로드 중...';
    });

    for (var student in studentAccounts) {
      final email = '${student['studentId']}@school.com';
      final password = student['password']!;
      final name = student['name']!;
      final studentId = student['studentId']!;
      final room = student['room']!;

      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );

        await FirebaseFirestore.instance.collection('students').doc(studentId).set({
          'name': name,
          'studentId': studentId,
          'room': room,
        });
      } catch (e) {
        debugPrint('오류 발생 (무시됨): $e');
      }
    }

    setState(() {
      isUploading = false;
      statusMessage = '✅ 계정 업로드 완료!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('엑셀로 학생 계정 업로드'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: pickExcelFile,
              child: const Text('엑셀 파일 선택하기'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: studentAccounts.length,
                itemBuilder: (context, index) {
                  final student = studentAccounts[index];
                  return Card(
                    child: ListTile(
                      title: Text('${student['name']} (${student['studentId']})'),
                      subtitle: Text('호실: ${student['room']}'),
                    ),
                  );
                },
              ),
            ),
            if (studentAccounts.isNotEmpty)
              ElevatedButton(
                onPressed: isUploading ? null : uploadToFirebase,
                child: const Text('🔥 Firebase로 업로드'),
              ),
            const SizedBox(height: 8),
            if (statusMessage.isNotEmpty)
              Text(statusMessage, style: const TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
