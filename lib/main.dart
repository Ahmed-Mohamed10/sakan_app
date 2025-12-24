import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // سطر الاستيراد الأساسي
import 'firebase_options.dart'; // استيراد الملف اللي أنت لسه منزله حالاً
import 'screens/login_screen.dart';

void main() async {
  // التأكد من أن جميع "مواسير" فلاتر جاهزة قبل بدء الاتصال
  WidgetsFlutterBinding.ensureInitialized();

  // تشغيل فيربيز باستخدام الإعدادات اللي نزلتها (Android, Web, Windows, etc.)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const SakanApp());
}

class SakanApp extends StatelessWidget {
  const SakanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'سكن - Sakan',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const LoginScreen(),
    );
  }
}
