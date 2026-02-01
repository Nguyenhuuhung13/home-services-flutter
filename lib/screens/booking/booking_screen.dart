import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import thư viện Firestore
import '../../models/service_model.dart';

class BookingScreen extends StatefulWidget {
  final ServiceModel service;
  const BookingScreen({super.key, required this.service});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  // --- KHAI BÁO BIẾN ---
  final _addressController = TextEditingController();
  final _noteController = TextEditingController();
  String _selectedPayment = 'Tiền mặt';
  bool _isLoading = false;
  bool _hasImage = false; // Biến trạng thái chụp ảnh

  @override
  void dispose() {
    _addressController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  // --- HÀM GỬI DỮ LIỆU THẬT LÊN FIREBASE ---
  Future<void> _saveBookingToFirebase() async {
    // 1. Kiểm tra nhập liệu
    if (_addressController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập địa chỉ!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Bật trạng thái loading
    setState(() => _isLoading = true);

    try {
      // 2. GỌI FIREBASE (Ghi dữ liệu thật)
      await FirebaseFirestore.instance.collection('bookings').add({
        'service_name': widget.service.name,
        'price': widget.service.price,
        'address': _addressController.text,
        'note': _noteController.text,
        'payment_method': _selectedPayment,
        'has_image': _hasImage,
        'status': 'pending',
        'created_at': FieldValue.serverTimestamp(),
      });

      // 3. Thành công -> Tắt loading và hiện thông báo
      if (mounted) {
        setState(() => _isLoading = false);
        _showSuccessDialog(); // Gọi hàm thông báo thành công
      }
    } catch (e) {
      // 4. Báo lỗi nếu có
      debugPrint("Lỗi Firebase: $e"); 
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi kết nối: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // --- HÀM HIỆN THÔNG BÁO THÀNH CÔNG (Hàm bạn bị thiếu lúc nãy) ---
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text("Thành công!"),
          ],
        ),
        content: const Text(
          "Đơn của bạn đã được GỬI LÊN HỆ THỐNG (Database).\nChúng tôi sẽ liên hệ sớm nhất.",
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Tắt Dialog
              Navigator.pop(context); // Quay về màn hình trước
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // --- GIAO DIỆN (UI) ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Đặt: ${widget.service.name}")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thông tin dịch vụ
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.service.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: widget.service.color.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(widget.service.icon, size: 40, color: widget.service.color),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.service.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text(widget.service.price, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Form nhập liệu
            const Text("Thông tin liên hệ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            TextField(
              controller: _addressController,
              decoration: const InputDecoration(labelText: "Địa chỉ nhà", prefixIcon: Icon(Icons.location_on_outlined), border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(labelText: "Ghi chú", prefixIcon: Icon(Icons.note_alt_outlined), border: OutlineInputBorder()),
            ),
            
            const SizedBox(height: 16),

            // Nút Chụp ảnh
            const Text("Hình ảnh hiện trường (Tùy chọn)", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {
                setState(() => _hasImage = !_hasImage);
              },
              child: Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey[400]!, style: BorderStyle.solid),
                ),
                child: _hasImage 
                  ? const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 40),
                        Text("Đã tải lên 1 ảnh", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                      ],
                    )
                  : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt, color: Colors.grey, size: 40),
                        Text("Bấm để chụp ảnh hư hỏng", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
              ),
            ),

            const SizedBox(height: 24),

            // Chọn thanh toán
            const Text("Thanh toán", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            _buildPaymentOption("Tiền mặt", Icons.money),
            _buildPaymentOption("Ví MoMo", Icons.account_balance_wallet, color: Colors.pink),
            _buildPaymentOption("Thẻ ATM", Icons.credit_card, color: Colors.blue),

            const SizedBox(height: 30),

            // Nút Xác nhận
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _saveBookingToFirebase,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1), foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: _isLoading
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text("XÁC NHẬN ĐẶT LỊCH", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, {Color color = Colors.green}) {
    return RadioListTile(
      value: title, groupValue: _selectedPayment, activeColor: const Color(0xFF0D47A1),
      title: Row(children: [Icon(icon, color: color), const SizedBox(width: 10), Text(title)]),
      onChanged: (value) => setState(() => _selectedPayment = value.toString()),
    );
  }
}