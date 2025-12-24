import 'package:flutter/material.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> services = [
      {"name": "سباكة", "icon": Icons.water_drop, "color": Colors.blue},
      {"name": "كهرباء", "icon": Icons.bolt, "color": Colors.amber},
      {"name": "تكييف", "icon": Icons.ac_unit, "color": Colors.cyan},
      {"name": "نجارة", "icon": Icons.handyman, "color": Colors.brown},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("مركز الصيانة")),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: services.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  services[index]['icon'],
                  size: 50,
                  color: services[index]['color'],
                ),
                const SizedBox(height: 10),
                Text(
                  services[index]['name'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
