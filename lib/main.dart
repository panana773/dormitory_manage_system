import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// 추가된 코드!
import 'firebase_options.dart';

// 만든 페이지 import
import 'pages/login_page.dart';
import 'pages/home_student.dart';
import 'pages/home_admin.dart';
import 'pages/upload_excel_page.dart';
import 'pages/leave_request_page.dart';
import 'pages/notice_page.dart';
import 'pages/account_info.dart';
import 'pages/dormitory_info.dart';
import 'pages/notice_check_page.dart';
import 'pages/com_note_apply.dart';
import 'pages/inquiry_stu.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Flutter 초기화

  // 🔥 Firebase 초기화 with flutterfire CLI 옵션
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp()); // 앱 실행
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '기숙사 관리 시스템',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home_student': (context) => const HomeStudent(),
        '/home_admin': (context) => const HomeAdmin(),
        '/upload_excel': (context) => const UploadExcelPage(),
        '/leave': (context) => const LeaveRequestPage(),
        '/notice': (context) => const NoticePage(),
        '/account': (context) => const AccountInfoPage(),
        '/dormitory': (context) => const DormitoryInfoPage(),
        '/notice_check': (context) => const NoticeCheckPage(),
        '/com_note': (context) => const ComNoteApplyPage(),
        '/inquiry': (context) => const InquiryStuPage(),
      },
    );
  }
}
