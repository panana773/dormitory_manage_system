import 'package:flutter/material.dart';

class HomeAdmin extends StatelessWidget {
  const HomeAdmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 관리자 이름, 이메일(또는 아이디)는 나중에 Firebase에서 불러오도록 수정 가능
    final adminName = 'Mr. Rogers';
    final adminEmail = '[email]';

    return Scaffold(
      appBar: AppBar(
        title: const Text('관리자 홈'),
        backgroundColor: Colors.black87,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.black87,
            padding: const EdgeInsets.fromLTRB((16), 48, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  adminName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  adminEmail,
                  style: const TextStyle(color: Colors.blueAccent),
                ),
              ],
            ),
          ),

          // 메뉴 리스트
          Expanded(
            child: ListView(
              children: [
                _buildMenuItem('계정 정보', () {
                  // TODO: 나중에 연결
                }),
                _buildMenuItem('기숙사 소개', () {
                  // TODO: 나중에 연결
                }),
                _buildMenuItem('기숙사 공지사항', () {
                  // TODO: 나중에 연결
                }),
                _buildMenuItem('외박 신청', () {
                  // TODO: 나중에 연결
                }),
                _buildMenuItem('컴퓨터 & 노트북 자습실 신청', () {
                  // TODO: 나중에 연결
                }),
                _buildMenuItem('엑셀 업로드', () {
                  Navigator.pushNamed(context, '/upload_excel');
                }),
              ],
            ),
          ),

          // 로그아웃 버튼
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                backgroundColor: Colors.grey[200],
              ),
              onPressed: () {
                // TODO: 로그아웃 기능 연결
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
