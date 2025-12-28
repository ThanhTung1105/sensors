# 📱 Motion Tracker - Sensors Demo

Ứng dụng demo cảm biến chuyển động (Motion Sensor) trong Flutter, phục vụ thực hành Chương 20 về Sensors.

## ✨ Tính năng

- ✅ Đo gia tốc chuyển động 3 trục (X, Y, Z)
- ✅ Đếm số lần lắc/nhảy (Shake Detection)
- ✅ Hiển thị trực quan với màu nền thay đổi
- ✅ Debounce logic chống nhiễu
- ✅ Hỗ trợ test trên máy ảo (Emulator)

## 🚀 Cài đặt & Chạy

### Bước 1: Cài dependencies
```bash
flutter pub get
```

### Bước 2: Chạy trên máy ảo
```bash
# Kiểm tra danh sách emulator
flutter emulators

# Khởi động emulator
flutter emulators --launch <tên_emulator>

# Chạy app
flutter run
```

### Bước 3: Mô phỏng cảm biến
1. Mở **Extended Controls** (nút `...` ở thanh bên emulator)
2. Chọn **Virtual Sensors**
3. Click nút **SHAKE DEVICE** hoặc kéo thanh **Accelerometer**

## 📖 Hướng dẫn chi tiết

Xem file [HUONG_DAN_MAY_AO.md](./HUONG_DAN_MAY_AO.md) để biết:
- Cách mô phỏng cảm biến trên máy ảo
- Giải thích logic code chi tiết
- Troubleshooting các lỗi thường gặp
- Bài tập nâng cao

## 📚 Tài liệu tham khảo

- [20_sensors.md](./20_sensors.md) - Giáo trình gốc
- [sensors_plus package](https://pub.dev/packages/sensors_plus)

## 🎯 Kiến thức học được

- Cách sử dụng `UserAccelerometer` để đo chuyển động
- StreamBuilder với sensor stream
- Công thức Pythagoras 3D: `√(x²+y²+z²)`
- Debounce pattern để chống spam event
- Hiểu sự khác biệt giữa Accelerometer vs UserAccelerometer

## ⚠️ Lưu ý

- Máy ảo chỉ phù hợp để test logic code
- Để test trải nghiệm thực tế, cần sử dụng thiết bị thật
- Ngưỡng phát hiện hiện tại: **15.0 m/s²**
- Debounce time: **500ms**

# 📱 Flutter Sensors Demo - Ứng dụng Cảm biến Toàn diện

Dự án thực hành 3 bài về cảm biến (Sensors) trong Flutter - Chương 20.

## 🎯 Tính năng

### ✅ Bài 1: Máy Đo Chuyển Động (Motion Tracker)
- **Cảm biến:** UserAccelerometer
- **Chức năng:** Đếm số lần lắc/nhảy, hiển thị gia tốc
- **Test:** Máy ảo ✅ | Máy thật ✅

### ✅ Bài 2: Nhà Thám Hiểm (Explorer Tool)
- **Cảm biến:** GPS + Magnetometer
- **Chức năng:** Hiển thị tọa độ GPS và La bàn số
- **Test:** Máy ảo ⚠️ (mô phỏng) | Máy thật ✅ (khuyến nghị)

### ✅ Bài 3: Đo Ánh Sáng (Light Meter)
- **Cảm biến:** Light Sensor
- **Chức năng:** Đo cường độ ánh sáng (LUX), theme tự động
- **Test:** Máy ảo ❌ | Máy thật ✅ (BẮT BUỘC)

## 🚀 Cài đặt & Chạy

### 1. Clone project
```bash
git clone <repository-url>
cd sensors
```

### 2. Cài đặt dependencies
```bash
flutter pub get
```

### 3. Chạy app
```bash
flutter run
```

## 📦 Packages sử dụng

- `sensors_plus: ^6.1.0` - Accelerometer, Gyroscope, Magnetometer
- `geolocator: ^13.0.0` - GPS Location
- `light_sensor: ^3.0.1` - Light Sensor
- `permission_handler: ^11.3.1` - Xin quyền

## 📖 Hướng dẫn chi tiết

- 📄 [TONG_KET_DU_AN.md](TONG_KET_DU_AN.md) - Tổng quan toàn bộ
- 📄 [BAI_2_TONG_HOP.md](BAI_2_TONG_HOP.md) - Hướng dẫn bài 2
- 📄 [HUONG_DAN_BAI_2.md](HUONG_DAN_BAI_2.md) - Chi tiết bài 2
- 📄 [HUONG_DAN_BAI_3.md](HUONG_DAN_BAI_3.md) - Chi tiết bài 3

## ⚠️ Lưu ý quan trọng

### Bài 1 & 2: Test trên máy ảo
- Sử dụng **Extended Controls** (Ctrl + Shift + >) để mô phỏng sensors
- **Location:** Set vị trí GPS
- **Virtual Sensors:** Điều chỉnh Magnetometer

### Bài 3: Chỉ test trên máy thật
- Android Emulator **KHÔNG** hỗ trợ Light Sensor
- Cần điện thoại thật có cảm biến ánh sáng
- Kết nối USB + Bật USB Debugging

## 🎓 Kiến thức học được

- ✅ Hiểu nguyên lý hoạt động của MEMS sensors
- ✅ Sử dụng StreamBuilder để lắng nghe dữ liệu liên tục
- ✅ Xử lý permissions (GPS, Location)
- ✅ Tính toán vật lý: Vector, atan2, Radian/Degree
- ✅ Debug trên Real Device
- ✅ Lifecycle management (dispose, pause, resume)

## 📸 Demo

### Menu chính
<img src="screenshots/menu.png" width="300" alt="Menu">

### Bài 1: Motion Tracker
<img src="screenshots/motion_tracker.png" width="300" alt="Motion Tracker">

### Bài 2: Explorer Tool
<img src="screenshots/explorer_tool.png" width="300" alt="Explorer Tool">

### Bài 3: Light Meter
<img src="screenshots/light_meter.png" width="300" alt="Light Meter">

## 🔧 Troubleshooting

### Lỗi build
```bash
flutter clean
flutter pub get
flutter run
```

### GPS không hoạt động
- **Máy ảo:** Extended Controls → Location → Set vị trí
- **Máy thật:** Bật GPS trong Settings + Ra ngoài trời

### Light Sensor không có
- **Máy ảo:** Bình thường (không hỗ trợ)
- **Máy thật:** Kiểm tra bằng app "Sensor Kinetics"

## 📚 Tài liệu tham khảo

- [Sensors Plus Documentation](https://pub.dev/packages/sensors_plus)
- [Geolocator Documentation](https://pub.dev/packages/geolocator)
- [Android Sensors Overview](https://developer.android.com/guide/topics/sensors/sensors_overview)

## 👨‍💻 Tác giả

Dự án thực hành môn Lập trình Mobile - Chương 20: Cảm biến

## 📄 License

This project is for educational purposes.
