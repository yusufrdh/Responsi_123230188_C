import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controllers.dart';

class ProfileView extends StatelessWidget {
  final AuthController authC = Get.find<AuthController>();
  final HomeController homeC = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, backgroundColor: Colors.blue, child: Icon(Icons.person, size: 50, color: Colors.white)),
            const SizedBox(height: 16),
            Obx(() => Text(homeC.username.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
            const SizedBox(height: 32),
            _buildSection('Kesan:', 'Praktikum ini sangat seru dan menjadi hal baru bagi aku untuk belajar flutter dengan state management GetX dan local storage Hive.'),
            _buildSection('Pesan:', 'Semoga praktikum tpm ini bisa berguna bagi aku di masa depan nanti.'),
            _buildSection('Kritik:', 'Sejauh ini belum ada sih mas hehe, udah sangat baik buat praktikum tpm kelas ini'),
            _buildSection('Saran:', 'semangat terus mas, bingung euy mau naro saran apa intinya semangat terus aja mas'),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: authC.logout,
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text('Logout', style: TextStyle(fontSize: 16, color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: Colors.black87, height: 1.5)),
        ],
      ),
    );
  }
}