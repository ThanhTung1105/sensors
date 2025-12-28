# 📱 HƯỚNG DẪN BÀI 2: NHÀ THÁM HIỂM (GPS + LA BÀN)

## ✅ ĐÃ HOÀN THÀNH

### 📂 Các file đã tạo/cập nhật:
1. ✔️ `lib/explorer_tool.dart` - Màn hình GPS + La bàn
2. ✔️ `lib/main.dart` - Thêm menu chọn bài thực hành
3. ✔️ `pubspec.yaml` - Đã thêm geolocator
4. ✔️ `android/app/src/main/AndroidManifest.xml` - Đã thêm quyền GPS

---

## 🚀 CÁCH CHẠY ỨNG DỤNG

### Bước 1: Chạy app
```powershell
flutter run
```

### Bước 2: Chọn "Bài 2: Nhà Thám Hiểm" từ menu chính

---

## 🎮 TEST TRÊN MÁY ẢO ANDROID EMULATOR

### ⚠️ HẠN CHẾ QUAN TRỌNG

**GPS trên máy ảo:**
- ✅ **CÓ THỂ** test được logic code
- ✅ **CÓ THỂ** set vị trí giả lập
- ❌ **KHÔNG THỂ** test độ chính xác thực tế
- ❌ **KHÔNG THỂ** test tốc độ tìm vệ tinh

**La bàn trên máy ảo:**
- ✅ **CÓ THỂ** test được (emulator có hỗ trợ magnetometer)
- ✅ **CÓ THỂ** điều chỉnh hướng bằng chuột
- ❌ **KHÔNG CHÍNH XÁC** như máy thật (không có từ trường thực)

---

## 📍 CÁCH MÔ PHỎNG GPS TRÊN MÁY ẢO

### Phương pháp 1: Sử dụng Extended Controls (KHUYẾN NGHỊ)

1. **Mở Extended Controls:**
   - Nhấn nút `...` (More) ở thanh bên phải emulator
   - Hoặc phím tắt: `Ctrl + Shift + >` (Windows)

2. **Chọn Location:**
   - Trong menu bên trái, chọn "Location"

3. **Thiết lập tọa độ:**

   #### Cách A: Dùng bản đồ (Đơn giản)
   - Kéo bản đồ đến vị trí bạn muốn (ví dụ: Đại học của bạn)
   - Nhấn nút **SET LOCATION**
   - ➡️ App sẽ hiển thị tọa độ đó!

   #### Cách B: Nhập tọa độ thủ công (Chính xác)
   - Nhập Latitude (Vĩ độ): Ví dụ `21.0285` (Hà Nội)
   - Nhập Longitude (Kinh độ): Ví dụ `105.8542` (Hà Nội)
   - Nhập Altitude (Độ cao): Ví dụ `10` (mét)
   - Nhấn **SET LOCATION**

   #### Cách C: Tìm kiếm địa điểm
   - Gõ tên địa điểm vào ô "Search location" (ví dụ: "Hanoi, Vietnam")
   - Chọn kết quả từ danh sách
   - Nhấn **SET LOCATION**

4. **Test di chuyển:**
   - Thử nhập nhiều vị trí khác nhau
   - Nhấn nút **Refresh GPS** trong app để cập nhật

---

## 🧭 CÁCH MÔ PHỎNG LA BÀN TRÊN MÁY ẢO

### Sử dụng Extended Controls:

1. **Mở Extended Controls** (giống như trên)

2. **Chọn Virtual Sensors:**
   - Trong menu bên trái, chọn "Virtual sensors"

3. **Điều chỉnh Magnetometer:**
   - Tìm phần **Magnetic field**
   - **Cách 1:** Kéo chuột trên hình điện thoại 3D để xoay
   - **Cách 2:** Kéo các thanh trượt X, Y, Z
   
4. **Quan sát app:**
   - Mũi tên la bàn sẽ quay theo
   - Số độ và hướng (Bắc/Nam/Đông/Tây) sẽ thay đổi

---

## 📊 NHỮNG GÌ BẠN SẼ THẤY

### Phần GPS (Trên):
```
📍
Vĩ độ (Lat): 21.0285
Kinh độ (Long): 105.8542
Độ cao (Alt): 10.0m

[Nút: Làm mới GPS]
```

### Phần La bàn (Dưới):
```
LA BÀN SỐ

45°
ĐÔNG BẮC (NE)

    ⬆️ (Mũi tên xoay)

Giá trị từ trường (µT)
X: 20.45  Y: 15.32  Z: -42.18
```

---

## ✅ KIỂM TRA LOGIC CODE

### Test 1: GPS Permission (Quyền truy cập)
**Mục đích:** Đảm bảo app xin quyền đúng cách

**Khi chạy lần đầu:**
1. App sẽ hiện popup "Allow to access location?"
2. Chọn **Allow** (hoặc **While using the app**)
3. GPS sẽ bắt đầu lấy tọa độ

**Nếu từ chối:**
- App sẽ hiển thị: "Quyền vị trí bị từ chối."
- Vào Settings điện thoại để bật lại

### Test 2: GPS Accuracy (Độ chính xác)
**Trên máy ảo:**
- Set location: `21.0285, 105.8542`
- App phải hiển thị **CHÍNH XÁC** tọa độ đó

**Trên máy thật (Khuyến nghị):**
- Ra ngoài trời (không có mái che)
- Đợi 10-30 giây để tìm vệ tinh
- Tọa độ sẽ chính xác hơn (sai số < 5m)

### Test 3: Compass Direction (Hướng la bàn)
**Test trên máy ảo:**
1. Xoay điện thoại 3D trong Extended Controls
2. Quan sát góc độ thay đổi (0° → 90° → 180° → 270° → 360°)
3. Kiểm tra tên hướng đúng:
   - 0° = Bắc (N)
   - 90° = Đông (E)
   - 180° = Nam (S)
   - 270° = Tây (W)

**Test trên máy thật (Khuyến nghị):**
1. Cầm điện thoại ngang, màn hình hướng lên
2. Xoay người 360° (vòng tròn)
3. Mũi tên phải luôn chỉ về một hướng (cực Bắc)

---

## ⚠️ TROUBLESHOOTING (Xử lý lỗi)

### Lỗi 1: "Hãy bật GPS (Location Service)!"
**Nguyên nhân:** GPS của emulator chưa bật

**Giải pháp:**
1. Mở Settings trên emulator
2. Chọn "Location"
3. Bật "Use location"

### Lỗi 2: "Quyền vị trí bị từ chối"
**Giải pháp:**
1. Mở Settings → Apps → sensors
2. Chọn "Permissions" → "Location"
3. Chọn "Allow all the time" hoặc "Allow only while using the app"

### Lỗi 3: La bàn không xoay / luôn là 0°
**Nguyên nhân:** Emulator chưa có dữ liệu từ trường

**Giải pháp:**
1. Vào Extended Controls → Virtual Sensors
2. Kéo thanh **Magnetic field X** qua trái hoặc phải
3. Nhấn nút **RESET POSITION** rồi kéo lại

### Lỗi 4: GPS luôn hiện "Đang lấy vị trí..."
**Giải pháp:**
1. Đảm bảo đã set location trong Extended Controls
2. Nhấn nút "Làm mới GPS" trong app
3. Nếu vẫn lỗi, restart emulator

---

## 🎯 YÊU CẦU BÁO CÁO (Nếu nộp bài)

### A. Trên Máy ảo (Được chấp nhận)
**Chụp 3 ảnh:**
1. **Ảnh 1:** Screenshot app hiển thị GPS + La bàn hoạt động
2. **Ảnh 2:** Screenshot Extended Controls → Location (chứng minh đã set vị trí)
3. **Ảnh 3:** Screenshot Extended Controls → Virtual Sensors (chứng minh đã điều chỉnh từ trường)

**Giải thích trong báo cáo:**
- "Do không có máy thật, em test trên Android Emulator"
- "GPS được mô phỏng bằng Extended Controls"
- "La bàn hoạt động nhưng không chính xác như máy thật (do không có từ trường Trái Đất thực)"

### B. Trên Máy thật (ĐIỂM CỘNG)
**Chụp 4 ảnh:**
1. **Ảnh 1:** Screenshot app hiển thị GPS (ngoài trời)
2. **Ảnh 2:** Selfie/ảnh bạn đang cầm điện thoại ở ngoài trời
3. **Ảnh 3:** Screenshot app hiển thị la bàn (trong quá trình xoay)
4. **Ảnh 4:** Video ngắn (5-10s) quay màn hình khi xoay điện thoại 360°, mũi tên la bàn luôn chỉ một hướng

---

## 📚 KIẾN THỨC BỔ SUNG

### Giải thích công thức tính hướng Bắc (Azimuth):

```dart
double heading = atan2(event.y, event.x); // Radian
double headingDegrees = heading * 180 / pi; // Độ
if (headingDegrees < 0) headingDegrees += 360; // Chuẩn hóa 0-360°
```

**Tại sao dùng atan2?**
- `atan2(y, x)` trả về góc từ trục X dương đến vector (x, y)
- Khác với `atan(y/x)`: atan2 xử lý đúng cả 4 góc phần tư (quadrant)
- Kết quả từ -180° đến +180° → Cộng 360 nếu âm để đưa về 0° - 360°

**Ví dụ:**
- Nếu x=1, y=0 → atan2(0,1) = 0° → **Đông**
- Nếu x=0, y=1 → atan2(1,0) = 90° → **Bắc**
- Nếu x=-1, y=0 → atan2(0,-1) = 180° → **Tây**
- Nếu x=0, y=-1 → atan2(-1,0) = -90° → +360 = 270° → **Nam**

### Tại sao phải dùng `Transform.rotate(angle: -heading)`?
- **Vấn đề:** Khi điện thoại xoay sang phải (+45°), mũi tên cũng xoay phải → SAI!
- **Đúng:** Mũi tên phải xoay **ngược lại** để luôn chỉ Bắc
- **Giải pháp:** Dùng `-heading` (góc âm) để xoay ngược chiều kim đồng hồ

---

## 🎓 BÀI TẬP NÂNG CAO (Tự nghiên cứu)

### Bài 1: Tính khoảng cách giữa 2 điểm GPS
**Gợi ý:**
- Dùng hàm `Geolocator.distanceBetween(lat1, lon1, lat2, lon2)`
- Cho phép người dùng nhập tọa độ đích (hoặc chọn trên bản đồ)
- Hiển thị khoảng cách theo km

### Bài 2: Định hướng đến điểm đích
**Gợi ý:**
- Tính góc từ vị trí hiện tại đến đích: `Geolocator.bearingBetween(...)`
- So sánh với hướng la bàn hiện tại
- Hiển thị mũi tên "Bạn cần xoay trái/phải bao nhiêu độ"

### Bài 3: Lưu lịch sử vị trí (Track Journey)
**Gợi ý:**
- Dùng `Geolocator.getPositionStream()` để lấy vị trí liên tục
- Lưu vào List: `List<Position>`
- Vẽ đường đi trên bản đồ (dùng package `google_maps_flutter`)

---

## 🌟 KẾT LUẬN

**Bạn ĐÃ học được:**
✅ Cách xin quyền GPS trong Flutter
✅ Sử dụng Geolocator để lấy tọa độ
✅ Hiểu nguyên lý hoạt động của Magnetometer
✅ Tính toán góc hướng Bắc từ dữ liệu từ trường
✅ Kết hợp 2 cảm biến để tạo công cụ hữu ích

**Lưu ý:**
- 📱 Máy ảo **CHỈ ĐỦ** để kiểm tra logic code
- 🌍 Máy thật cần thiết để test **độ chính xác và trải nghiệm người dùng**
- 🧭 La bàn trên máy thật bị ảnh hưởng bởi kim loại xung quanh (ốp lưng, bàn sắt...)

**Bước tiếp theo:**
- Nếu có máy thật: Ra ngoài trời test GPS và xoay người 360° test la bàn
- Nếu chỉ có máy ảo: Chụp đầy đủ 3 ảnh theo hướng dẫn phần báo cáo

---

**Chúc bạn thành công! 🚀**

Nếu gặp lỗi hoặc thắc mắc, hãy kiểm tra lại phần TROUBLESHOOTING ở trên.

