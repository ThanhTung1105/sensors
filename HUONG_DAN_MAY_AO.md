# 📱 HƯỚNG DẪN CHI TIẾT: MOTION TRACKER TRÊN MÁY ẢO

## ✅ Project đã được setup hoàn chỉnh!

### 📂 Các file đã tạo:
1. ✔️ `lib/motion_tracker.dart` - Màn hình chính đo chuyển động
2. ✔️ `lib/main.dart` - Đã cập nhật để chạy Motion Tracker
3. ✔️ `pubspec.yaml` - Đã thêm sensors_plus và permission_handler

---

## 🚀 BƯỚC 1: CHẠY ỨNG DỤNG

### Trên Android Emulator:

```powershell
# Khởi động emulator (hoặc mở từ Android Studio)
flutter emulators --launch <tên_emulator>

# Chạy app
flutter run
```

### Hoặc từ IDE:
1. Mở Android Studio / VS Code
2. Chọn emulator từ danh sách devices
3. Nhấn Run/Debug (F5)

---

## 🎮 BƯỚC 2: MÔ PHỎNG CẢM BIẾN TRÊN MÁY ẢO

### Phương pháp 1: Sử dụng Extended Controls (KHUYẾN NGHỊ)

1. **Mở Extended Controls:**
   - Nhấn nút `...` (More) ở thanh bên phải emulator
   - Hoặc tổ hợp phím: `Ctrl + Shift + >` (Windows)

2. **Chọn Virtual Sensors:**
   - Trong menu bên trái, chọn "Virtual sensors"

3. **Có 2 cách mô phỏng:**

   #### Cách A: Shake Device (Đơn giản nhất)
   - Kéo xuống phần **Additional sensors**
   - Tìm nút **SHAKE DEVICE**
   - Click vào nút này
   - ➡️ App sẽ hiển thị SHAKE COUNT tăng lên!

   #### Cách B: Điều chỉnh Accelerometer thủ công
   - Tìm phần **Accelerometer**
   - Kéo các thanh trượt:
     - **X-axis**: Di chuyển ngang (trái/phải)
     - **Y-axis**: Di chuyển dọc (trên/dưới)
     - **Z-axis**: Di chuyển sâu (xa/gần)
   - Kéo mạnh để vượt ngưỡng **15.0 m/s²**
   - ➡️ Màu nền sẽ đổi và count tăng!

---

## 📊 BƯỚC 3: QUAN SÁT KẾT QUẢ

### Những gì bạn sẽ thấy:

```
╔═══════════════════════════════════╗
║    SHAKE COUNT: 5                 ║
║                                   ║
║    Gia tốc hiện tại:             ║
║    18.45 m/s²                    ║
║                                   ║
║    Chi tiết cảm biến:            ║
║    X: 2.45 m/s²                  ║
║    Y: -1.23 m/s²                 ║
║    Z: 18.12 m/s²                 ║
╚═══════════════════════════════════╝
```

### Giải thích:
- **SHAKE COUNT**: Số lần phát hiện chuyển động mạnh (> 15 m/s²)
- **Gia tốc hiện tại**: Tổng gia tốc 3 trục (√(x²+y²+z²))
- **X, Y, Z**: Giá trị từng trục riêng lẻ
- **Màu nền**: Thay đổi ngẫu nhiên mỗi lần "lắc"

---

## 🎯 BƯỚC 4: KIỂM TRA LOGIC CODE

### Test các trường hợp:

#### Test 1: Threshold (Ngưỡng)
- **Mục đích:** Đảm bảo chỉ đếm khi vượt 15 m/s²
- **Cách test:**
  1. Kéo accelerometer nhẹ (dưới 15) → Không đếm ✅
  2. Kéo mạnh (trên 15) → Đếm tăng ✅

#### Test 2: Debounce (Chống nhiễu)
- **Mục đích:** Không đếm liên tục trong 500ms
- **Cách test:**
  1. Click "SHAKE DEVICE" liên tục nhiều lần
  2. Count chỉ tăng cách nhau ít nhất 0.5 giây ✅

#### Test 3: Reset
- **Cách test:**
  1. Nhấn nút Floating Action Button (⟳) ở góc phải
  2. Count về 0, màu nền về xám ✅

---

## ⚠️ HẠN CHẾ CỦA MÁY ẢO

### Những gì KHÔNG test được trên máy ảo:

❌ **Độ nhạy thực tế:**
- Máy ảo không có "cảm giác" chuyển động tự nhiên
- Không thể test người dùng nhảy/chạy thật

❌ **Độ trễ (Latency):**
- Máy ảo phản hồi ngay lập tức
- Máy thật có độ trễ ~50-100ms (quan trọng cho game)

❌ **Nhiễu (Noise):**
- Máy thật có rung động nhỏ từ môi trường
- Máy ảo cho giá trị "sạch" hoàn hảo

❌ **Tiết kiệm pin:**
- Không test được việc sensor ảnh hưởng đến pin

---

## ✅ NHỮNG GÌ BẠN VẪN HỌC ĐƯỢC VỚI MÁY ẢO

✅ **Hiểu nguyên lý:**
- Cách accelerometer trả về 3 trục X, Y, Z
- Công thức tính tổng gia tốc: √(x²+y²+z²)

✅ **Thực hành code:**
- StreamBuilder với sensor stream
- Xử lý debounce (chống spam)
- setState để cập nhật UI

✅ **Debug logic:**
- Kiểm tra threshold có đúng không
- Test các edge case (giá trị cực đại/cực tiểu)

---

## 🎓 KIẾN THỨC BỔ SUNG

### Giải thích công thức Pythagoras 3D:

```dart
double acceleration = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
```

**Tại sao cần công thức này?**
- Điện thoại có thể ở bất kỳ góc độ nào trong không gian 3D
- Chúng ta cần **tổng lực** chứ không phải từng trục riêng lẻ
- Giống như tính độ dài vector trong không gian:
  ```
  Nếu x=3, y=4, z=0
  → Tổng = √(9+16+0) = √25 = 5 m/s²
  ```

### Tại sao dùng UserAccelerometer thay vì Accelerometer?

| Loại | Đặc điểm |
|------|----------|
| **Accelerometer** | Bao gồm trọng lực (9.8 m/s²) |
| **UserAccelerometer** | Đã trừ đi trọng lực, chỉ còn chuyển động thực |

**Ví dụ:**
- Điện thoại nằm yên trên bàn:
  - `Accelerometer.z` = 9.8 (đọc được trọng lực)
  - `UserAccelerometer.z` = 0 (không có chuyển động)

---

## 📝 BÀI TẬP NÂNG CAO (TỰ NGHIÊN CỨU)

### Bài 1: Thêm chế độ "Đếm bước chân"
**Gợi ý:**
- Giảm threshold xuống ~10 m/s²
- Đếm chỉ khi có dao động đều đặn (nhịp điệu)
- Tham khảo: Peak detection algorithm

### Bài 2: Vẽ đồ thị gia tốc
**Gợi ý:**
- Dùng package `fl_chart`
- Lưu 50 giá trị gần nhất vào List
- Vẽ đồ thị 3 đường X, Y, Z theo thời gian

### Bài 3: Phát hiện "Rơi tự do"
**Gợi ý:**
- Khi tổng gia tốc ≈ 0 → Đang rơi (free fall)
- Hiện cảnh báo "⚠️ PHONE IS FALLING!"

---

## 🐛 TROUBLESHOOTING

### Lỗi 1: "No devices available"
**Giải pháp:**
```powershell
# Kiểm tra danh sách emulator
flutter emulators

# Khởi động emulator
flutter emulators --launch <tên>
```

### Lỗi 2: "Sensor data always 0"
**Nguyên nhân:** Emulator chưa mở Virtual Sensors
**Giải pháp:** Làm theo BƯỚC 2 ở trên

### Lỗi 3: Count tăng liên tục không dừng
**Nguyên nhân:** Quên reset thanh trượt Accelerometer
**Giải pháp:** 
1. Vào Extended Controls → Virtual Sensors
2. Nhấn nút "RESET POSITION" ở dưới cùng

---

## 🎉 KẾT LUẬN

**Bạn ĐÃ hoàn thành được:**
✅ Setup project Flutter với sensor
✅ Hiểu cách accelerometer hoạt động
✅ Xây dựng logic phát hiện chuyển động
✅ Test cơ bản trên máy ảo

**Bước tiếp theo (Nếu có máy thật):**
1. Cắm điện thoại vào USB
2. Bật USB Debugging
3. Chạy `flutter run`
4. Ra ngoài trời và nhảy/chạy thật!

---

**📌 Lưu ý:** 
- Code này hoàn toàn giống tài liệu `20_sensors.md`
- Đã thêm phần hướng dẫn cho máy ảo (panel màu cam)
- Có thể nộp báo cáo với screenshot từ emulator (giải thích không có máy thật)

---

**Chúc bạn thành công! 🚀**
Nếu có thắc mắc, hãy hỏi tiếp nhé!

