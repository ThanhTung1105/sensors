import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class MotionTracker extends StatefulWidget {
  const MotionTracker({super.key});

  @override
  State<MotionTracker> createState() => _MotionTrackerState();
}

class _MotionTrackerState extends State<MotionTracker> {
  // Biến đếm số lần lắc
  int _shakeCount = 0;
  // Ngưỡng rung lắc (m/s2)
  static const double _shakeThreshold = 15.0;
  DateTime _lastShakeTime = DateTime.now();

  // Màu nền thay đổi theo cường độ
  Color _bgColor = Colors.blueGrey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: const Text("Motion Tracker - Shake to Count"),
        backgroundColor: Colors.blueGrey[800],
      ),
      body: StreamBuilder<UserAccelerometerEvent>(
        stream: userAccelerometerEventStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          final event = snapshot.data!;
          // Tính tổng gia tốc (Pythagoras 3D): Căn bậc 2 của tổng bình phương 3 trục
          // Công thức: a = sqrt(x^2 + y^2 + z^2)
          double acceleration = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);

          // Logic phát hiện lắc
          if (acceleration > _shakeThreshold) {
            final now = DateTime.now();
            // Debounce 500ms: Bỏ qua các dao động dư chấn ngay sau cú lắc chính
            if (now.difference(_lastShakeTime).inMilliseconds > 500) {
              _lastShakeTime = now;
              // Cập nhật trạng thái
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  _shakeCount++;
                  _bgColor = Colors.primaries[Random().nextInt(Colors.primaries.length)];
                });
              });
            }
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.vibration, size: 80, color: Colors.white),
                const SizedBox(height: 20),
                Text(
                  "SHAKE COUNT: $_shakeCount",
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Gia tốc hiện tại:\n${acceleration.toStringAsFixed(2)} m/s²",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 40),
                // Hiển thị chi tiết 3 trục
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Chi tiết cảm biến:",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 10),
                      _buildAxisData("X", event.x),
                      _buildAxisData("Y", event.y),
                      _buildAxisData("Z", event.z),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                // Hướng dẫn cho máy ảo
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.orange[900]?.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.orangeAccent),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.info_outline, color: Colors.orangeAccent, size: 30),
                      SizedBox(height: 10),
                      Text(
                        "📱 HƯỚNG DẪN CHO MÁY ẢO:",
                        style: TextStyle(
                          color: Colors.orangeAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 14
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "1. Mở Extended Controls (... ở thanh bên)\n"
                        "2. Chọn 'Virtual sensors'\n"
                        "3. Kéo thanh trượt Accelerometer\n"
                        "4. Hoặc click 'SHAKE DEVICE'",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _shakeCount = 0;
            _bgColor = Colors.blueGrey;
          });
        },
        backgroundColor: Colors.white,
        child: const Icon(Icons.refresh, color: Colors.blueGrey),
      ),
    );
  }

  Widget _buildAxisData(String axis, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$axis:",
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          Text(
            "${value.toStringAsFixed(2)} m/s²",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

