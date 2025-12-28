import 'dart:async';
import 'package:flutter/material.dart';
import 'package:light_sensor/light_sensor.dart';

class LightMeter extends StatefulWidget {
  const LightMeter({super.key});

  @override
  State<LightMeter> createState() => _LightMeterState();
}

class _LightMeterState extends State<LightMeter> with WidgetsBindingObserver {
  int _luxValue = 0;
  StreamSubscription? _subscription;
  bool _hasSensor = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initLightSensor();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _subscription?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _initLightSensor();
    } else if (state == AppLifecycleState.paused) {
      _subscription?.cancel();
    }
  }

  Future<void> _initLightSensor() async {
    try {
      final hasSensor = await LightSensor.hasSensor();

      if (hasSensor == true) {
        _subscription = LightSensor.luxStream().listen(
          (int luxValue) {
            if (mounted) {
              setState(() {
                _luxValue = luxValue;
                _hasSensor = true;
                _errorMessage = '';
              });
            }
          },
          onError: (error) {
            if (mounted) {
              setState(() {
                _hasSensor = false;
                _errorMessage = 'Không thể đọc cảm biến ánh sáng';
              });
            }
          },
        );
      } else {
        if (mounted) {
          setState(() {
            _hasSensor = false;
            _errorMessage = 'Thiết bị không có cảm biến ánh sáng';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasSensor = false;
          _errorMessage = 'Lỗi: $e';
        });
      }
    }
  }

  // Phân loại độ sáng
  String getLightStatus(int lux) {
    if (lux < 10) return "TỐI OM 🌑";
    if (lux < 50) return "RẤT TỐI 🌘";
    if (lux < 150) return "TỐI VỪA 🌗";
    if (lux < 500) return "SÁNG VỪA 🏠";
    if (lux < 1000) return "SÁNG 💡";
    if (lux < 5000) return "RẤT SÁNG 🔆";
    if (lux < 10000) return "CỰC SÁNG ☀️";
    return "CHÓI MẮT ⚡";
  }

  // Mô tả chi tiết
  String getLightDescription(int lux) {
    if (lux < 10) return "Phòng kín không đèn";
    if (lux < 50) return "Ánh sáng yếu (đèn ngủ)";
    if (lux < 150) return "Phòng tối có đèn nhỏ";
    if (lux < 500) return "Trong nhà ánh sáng vừa";
    if (lux < 1000) return "Phòng sáng hoặc văn phòng";
    if (lux < 5000) return "Cửa sổ hoặc ban ngày trong nhà";
    if (lux < 10000) return "Ngoài trời có bóng râm";
    if (lux < 20000) return "Ngoài trời trời có mây";
    return "Ngoài trời trời nắng gắt";
  }

  Color getBackgroundColor(int lux) {
    if (lux < 10) return Colors.black;
    if (lux < 50) return const Color(0xFF1a1a1a);
    if (lux < 150) return const Color(0xFF2d2d2d);
    if (lux < 500) return const Color(0xFF4a4a4a);
    if (lux < 1000) return const Color(0xFF6b6b6b);
    if (lux < 5000) return const Color(0xFF9e9e9e);
    if (lux < 10000) return const Color(0xFFe0e0e0);
    return Colors.white;
  }

  Color getTextColor(int lux) {
    return lux < 500 ? Colors.white : Colors.black;
  }

  IconData getLightIcon(int lux) {
    if (lux < 10) return Icons.nights_stay;
    if (lux < 50) return Icons.bedtime;
    if (lux < 150) return Icons.nightlight;
    if (lux < 500) return Icons.lightbulb_outline;
    if (lux < 1000) return Icons.lightbulb;
    if (lux < 5000) return Icons.wb_sunny_outlined;
    if (lux < 10000) return Icons.wb_sunny;
    return Icons.light_mode;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = _luxValue < 500;
    final bgColor = getBackgroundColor(_luxValue);
    final textColor = getTextColor(_luxValue);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text("Light Meter - Đo Ánh Sáng"),
        backgroundColor: isDark ? Colors.grey[900] : Colors.orange[700],
        foregroundColor: Colors.white,
      ),
      body: !_hasSensor
          ? _buildErrorView()
          : AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              color: bgColor,
              child: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icon ánh sáng
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            getLightIcon(_luxValue),
                            key: ValueKey(_luxValue ~/ 1000),
                            size: 120,
                            color: isDark
                                ? Colors.yellow[700]
                                : Colors.orange[800],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Giá trị LUX lớn
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.1)
                                : Colors.black.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white30
                                  : Colors.black26,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "$_luxValue",
                                style: TextStyle(
                                  fontSize: 70,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                  fontFamily: 'monospace',
                                ),
                              ),
                              Text(
                                "LUX",
                                style: TextStyle(
                                  fontSize: 20,
                                  letterSpacing: 3,
                                  color: textColor.withOpacity(0.7),
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Trạng thái ánh sáng
                        Text(
                          getLightStatus(_luxValue),
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 10),

                        // Mô tả
                        Text(
                          getLightDescription(_luxValue),
                          style: TextStyle(
                            fontSize: 18,
                            color: textColor.withOpacity(0.7),
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 40),

                        // Thanh progress
                        _buildLightBar(_luxValue, textColor),

                        const SizedBox(height: 40),

                        // Thông tin bổ sung
                        _buildInfoCard(isDark, textColor),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildLightBar(int lux, Color textColor) {
    // Tính phần trăm (log scale để hiển thị đẹp)
    double percentage = (lux / 20000).clamp(0.0, 1.0);

    return Column(
      children: [
        Text(
          "Cường độ ánh sáng",
          style: TextStyle(
            color: textColor.withOpacity(0.7),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          height: 20,
          decoration: BoxDecoration(
            color: textColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                lux < 500 ? Colors.blue : Colors.orange,
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "0",
              style: TextStyle(
                color: textColor.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
            Text(
              "20k+",
              style: TextStyle(
                color: textColor.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoCard(bool isDark, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black12,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: textColor.withOpacity(0.7),
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                "Tham khảo giá trị LUX",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          _buildInfoRow("🌑 0-10 lux:", "Tối hoàn toàn", textColor),
          _buildInfoRow("🏠 100-500 lux:", "Trong nhà", textColor),
          _buildInfoRow("☁️ 1,000-10,000 lux:", "Trời nhiều mây", textColor),
          _buildInfoRow("☀️ 10,000-25,000 lux:", "Ngoài trời nắng", textColor),
          _buildInfoRow("⚡ 25,000+ lux:", "Nắng gắt mùa hè", textColor),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: textColor.withOpacity(0.9),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: textColor.withOpacity(0.6),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 100,
              color: Colors.orange,
            ),
            const SizedBox(height: 30),
            Text(
              _errorMessage.isNotEmpty
                  ? _errorMessage
                  : "Thiết bị không có cảm biến ánh sáng",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              "Lưu ý:\n"
              "• Một số thiết bị Android không có light sensor\n"
              "• Emulator hầu như không hỗ trợ sensor này\n"
              "• Cần test trên máy thật có cảm biến ánh sáng",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _hasSensor = true;
                  _errorMessage = '';
                });
                _initLightSensor();
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Thử lại"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

