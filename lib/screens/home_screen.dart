import 'package:flutter/material.dart';
// جرب تكتب اسم المشروع بتاعك بدل sakan_app لو مسميه اسم تاني
import 'package:sakan_app/models/lib/models/housing.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سكن - اكتشف شقتك")),
      body: ListView.builder(
        // لو لسه فيه خط أحمر هنا، اقف بالماوس عليه وشوف الرسالة
        itemCount: sakanList.length,
        itemBuilder: (context, index) {
          final item = sakanList[index];
          return Card(
            child: ListTile(
              leading: Icon(item.icon),
              title: Text(item.title),
              subtitle: Text(item.location),
              trailing: Text(item.price),
            ),
          );
        },
      ),
    );
  }
}
