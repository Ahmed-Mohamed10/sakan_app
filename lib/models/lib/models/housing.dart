import 'package:flutter/material.dart';

class Housing {
  final String title;
  final String location;
  final String price;
  final String description;
  final IconData icon;

  Housing({
    required this.title,
    required this.location,
    required this.price,
    required this.description,
    this.icon = Icons.apartment,
  });
}

// تأكد إن الاسم هنا sakanList عشان الهوم تقدر تشوفه
List<Housing> sakanList = [
  Housing(
    title: "شقة مفروشة VIP",
    location: "بين السرايات",
    price: "4500 ج",
    description: "قريبة من جامعة القاهرة.",
    icon: Icons.star,
  ),
  Housing(
    title: "غرفة طالب هادئة",
    location: "الدقي",
    price: "3000 ج",
    description: "شاملة الكهرباء والإنترنت.",
    icon: Icons.person,
  ),
];
