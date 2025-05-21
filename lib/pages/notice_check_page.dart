import 'package:flutter/material.dart';

class NoticeCheckPage extends StatelessWidget {
  const NoticeCheckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('기숙사 공지사항')),
      body: const Center(child: Text('기숙사 공지사항 페이지')),
    );
  }
}
