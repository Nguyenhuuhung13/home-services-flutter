import 'package:flutter/material.dart';
import '../models/service_model.dart'; // Import file model vừa tạo ở trên

class ServiceItem extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onTap; // Hàm xử lý khi bấm vào

  const ServiceItem({super.key, required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 60, height: 60,
          decoration: BoxDecoration(
            color: service.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(service.icon, color: service.color, size: 30),
        ),
        title: Text(service.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(service.price, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        trailing: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade50, foregroundColor: Colors.blue),
          child: const Text("Đặt"),
        ),
      ),
    );
  }
}