import 'package:flutter/material.dart';

class DormitoryInfoPage extends StatelessWidget {
  const DormitoryInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('기숙사 소개')),
      body: const Center(child: Text('기숙사 소개 페이지')),
    );
  }
}
