import 'package:flutter/material.dart';

class InquiryStuPage extends StatelessWidget {
  const InquiryStuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('문의')),
      body: const Center(child: Text('문의 페이지')),
    );
  }
}
