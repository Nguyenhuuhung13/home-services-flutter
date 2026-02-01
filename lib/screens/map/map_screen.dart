import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Vị trí mặc định (Ví dụ: Đại học Thủy Lợi) - Bạn có thể đổi tọa độ khác
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(21.0073, 105.8247), 
    zoom: 14.0,
  );

  // Danh sách các thợ (Marker)
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _addWorkerMarkers();
  }

  // Hàm tạo vị trí giả của thợ
  void _addWorkerMarkers() {
    setState(() {
      _markers.add(
        const Marker(
          markerId: MarkerId('tho_dien'),
        position: LatLng(21.0080, 105.8250),
          infoWindow: InfoWindow(title: 'Nguyễn Văn A', snippet: 'Thợ Điện - 4.8★'),
        ),
      );
      _markers.add(
        const Marker(
          markerId: MarkerId('tho_nuoc'),
          position: LatLng(21.0060, 105.8230),
          infoWindow: InfoWindow(title: 'Trần Thị B', snippet: 'Dọn Nhà - 5.0★'),
        ),
      );
      _markers.add(
        const Marker(
          markerId: MarkerId('cuu_ho'),
          position: LatLng(21.0100, 105.8200),
          infoWindow: InfoWindow(title: 'Gara Ô Tô X', snippet: 'Cứu hộ 24/7'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BẢN ĐỒ GOOGLE MAPS
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _initialPosition,
            markers: _markers, // Hiển thị các chấm đỏ
            myLocationEnabled: true, // Hiển thị chấm xanh vị trí của mình
            myLocationButtonEnabled: true,
          ),

          // 2. THANH TÌM KIẾM NỔI BÊN TRÊN
          Positioned(
            top: 50, left: 15, right: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Tìm thợ quanh đây...',
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Colors.blue),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}