import 'package:flutter/material.dart';

class ServiceModel {
  final String name;      // Tên dịch vụ
  final String price;     // Giá tiền
  final IconData icon;    // Icon
  final Color color;      // Màu nền

  ServiceModel({
    required this.name,
    required this.price,
    required this.icon,
    required this.color,
  });
}

// Dữ liệu giả (Mock Data)
final List<ServiceModel> mockServices = [
  ServiceModel(name: 'Sửa Điện Lạnh', price: '200.000đ', icon: Icons.ac_unit, color: Colors.blue),
  ServiceModel(name: 'Dọn Dẹp Nhà', price: '100.000đ/h', icon: Icons.cleaning_services, color: Colors.green),
  ServiceModel(name: 'Sửa Ống Nước', price: '150.000đ', icon: Icons.water_drop, color: Colors.cyan),
  ServiceModel(name: 'Sửa Đồ Gỗ', price: 'Thỏa thuận', icon: Icons.chair, color: Colors.brown),
  ServiceModel(name: 'Cứu Hộ Xe', price: '300.000đ', icon: Icons.car_repair, color: Colors.red),
];