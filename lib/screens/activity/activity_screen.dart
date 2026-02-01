import 'package:flutter/material.dart';
import 'dart:async'; // Thư viện dùng để đếm giờ

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  // Biến trạng thái giả lập
  String _currentStatus = "Đang tìm thợ gần bạn...";
  Color _statusColor = Colors.orange;
  double _progressValue = 0.2;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startSimulation();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hủy bộ đếm khi thoát màn hình
    super.dispose();
  }

  // --- HÀM GIẢ VỜ CẬP NHẬT TRẠNG THÁI THEO THỜI GIAN ---
  void _startSimulation() {
    // 1. Sau 3 giây -> Chuyển sang "Thợ đã nhận đơn"
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _currentStatus = "Thợ Nguyễn Văn B đã nhận đơn!";
          _statusColor = Colors.blue;
          _progressValue = 0.5;
        });
      }
    });

    // 2. Sau 6 giây -> Chuyển sang "Thợ đang đến"
    Timer(const Duration(seconds: 6), () {
      if (mounted) {
        setState(() {
          _currentStatus = "Thợ đang đến (cách 2km)...";
          _statusColor = Colors.purple;
          _progressValue = 0.8;
        });
      }
    });

    // 3. Sau 9 giây -> Chuyển sang "Đang làm việc"
    Timer(const Duration(seconds: 9), () {
      if (mounted) {
        setState(() {
          _currentStatus = "Đang tiến hành sửa chữa...";
          _statusColor = Colors.green;
          _progressValue = 1.0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Theo dõi hoạt động"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          // Nút reset để bạn demo lại cho thầy xem
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _currentStatus = "Đang tìm thợ gần bạn...";
                _statusColor = Colors.orange;
                _progressValue = 0.2;
              });
              _startSimulation();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- PHẦN ĐƠN HÀNG ĐANG CHẠY (REAL-TIME DEMO) ---
          const Text(
            "Cập nhật trực tiếp",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _statusColor.withOpacity(0.5),
                width: 2,
              ), // Viền đổi màu theo trạng thái
              boxShadow: [
                BoxShadow(
                  color: _statusColor.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.radar, color: Colors.red),
                    const SizedBox(width: 8),
                    const Text(
                      "LIVE STATUS",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "Vừa xong",
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.ac_unit,
                        color: Colors.blue,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Bảo dưỡng điều hòa",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 4),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          child: Text(
                            _currentStatus,
                            key: ValueKey<String>(
                              _currentStatus,
                            ), // Để tạo hiệu ứng đổi chữ
                            style: TextStyle(
                              color: _statusColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Thanh tiến trình giả lập
                LinearProgressIndicator(
                  value: _progressValue,
                  backgroundColor: Colors.grey[200],
                  color: _statusColor,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // --- PHẦN LỊCH SỬ CŨ ---
          const Text(
            "Lịch sử",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          _buildHistoryItem(
            "Sửa ống nước",
            "Hoàn thành - Hôm qua",
            Colors.green,
            Icons.water_drop,
          ),
          _buildHistoryItem(
            "Sửa điện",
            "Hoàn thành - 20/05/2025",
            Colors.orange,
            Icons.electrical_services,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(
    String title,
    String time,
    Color color,
    IconData icon,
  ) {
    return GestureDetector(
      onTap: () {
        // Hiện bảng đánh giá
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text("Đánh giá dịch vụ"),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Bạn hài lòng chứ?"),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.amber),
                    Icon(Icons.star, color: Colors.amber),
                    Icon(Icons.star, color: Colors.amber),
                    Icon(Icons.star, color: Colors.amber),
                    Icon(Icons.star, color: Colors.amber),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Gửi"),
              ),
            ],
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(time, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const Text(
              "Đánh giá",
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
