import 'package:flutter/material.dart';
// ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
import 'package:sakan_app/models/lib/models/language_data.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String currentLang = 'ar';

  void changeLanguage(String lang) {
    setState(() {
      currentLang = lang;
    });
  }

  @override
  Widget build(BuildContext context) {
    // السطر ده هيشتغل فوراً لو الـ Import سليم والملف التاني محفوظ
    final words = LanguageData.translations[currentLang]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(words['profile']!),
        actions: [
          _langButton('AR', 'ar', Colors.blue),
          _langButton('EN', 'en', Colors.green),
          _langButton('DE', 'de', Colors.black),
          _langButton('ZH', 'zh', Colors.red),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.blueAccent],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    words['id_card']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 50, color: Colors.blue),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "أحمد محمد (قناوي)",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    words['university']!,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.white,
                    child: const Icon(Icons.qr_code_2, size: 60),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: const Icon(Icons.business, color: Colors.blue),
                title: Text(words['company']!),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _langButton(String label, String code, Color color) {
    return TextButton(
      onPressed: () => changeLanguage(code),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
