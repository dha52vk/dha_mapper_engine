# DHA Mapper

**DHA Mapper** (`com.dha.mapper`) là phiên bản tùy biến phát triển dựa trên **K7XD Mapper Engine (v1.2.43)** — ứng dụng ánh xạ bàn phím và chuột (keymapper) giúp mang lại trải nghiệm điều khiển mượt mà, phản hồi nhanh cho game Android thông qua **Shizuku** mà không cần root.

---

## Thông tin ứng dụng

| Thuộc tính | Giá trị |
| :--- | :--- |
| **Tên ứng dụng** | DHA Mapper |
| **Package Name** | `com.dha.mapper` |
| **Phiên bản** | `1.2.43` (versionCode `45`) |
| **Nền tảng gốc** | K7XD Mapper Engine (`com.datpc207.vdmaper`) |
| **Android tối thiểu** | Android 12L (API 32) |
| **Target SDK** | API 36 |
| **Kiến trúc hỗ trợ** | `arm64-v8a` |

---

## Tính năng chính

- **Ánh xạ Bàn phím & Chuột không cần Root:** Sử dụng dịch vụ Shizuku và thư viện native (`libvdmaper_input.so`) để đọc trực tiếp sự kiện từ thiết bị ngoại vi (USB OTG / Bluetooth) và mô phỏng thao tác cảm ứng.
- **Đa dạng chế độ nút map:**
  - **Tap / Auto Tap / Release Tap:** Chạm đơn, tự động chạm liên tục, hoặc kích hoạt khi nhả phím.
  - **Joystick (WASD):** Điều hướng ảo mượt mà với tùy chỉnh độ mượt, chế độ random và phím đối triệt tiêu.
  - **FPS Look & Cursor:** Điều khiển góc nhìn FPS, con trỏ chuột ảo, tùy chỉnh độ nhạy và tần số quét chuột (polling rate).
  - **Radial & Macro Editor:** Hỗ trợ vòng chọn nhanh và trình soạn thảo macro (`tap`, `swipe`, `sleep`, `mouse`, `swmap`, `keydown`/`keyup`, `loop`, `onrelease`).
  - **Chuyển đổi nhanh cấu hình (Switch Mapping):** Xuất/nhập cấu hình JSON (`DHA_*.json`).
- **Hot-Plug thiết bị ngoại vi (Mới):**
  - Tự động lắng nghe sự kiện cắm, rút hoặc thay đổi bàn phím/chuột vật lý ngay cả khi đang chơi game và ứng dụng chính đang ở nền (`FloatingOverlayService` + `HotPlugHelper`).
  - Hiển thị thông báo kết nối/ngắt kết nối và tự động khởi động lại bộ thu tín hiệu (`NativeInputGrabber`) với cơ chế debounce để nhận thiết bị mới tức thì.
- **Giao diện Cyber-Gaming hiện đại:**
  - Thiết kế lại bảng màu theo phong cách Esports / Cyber-Gaming (tông Obsidian kết hợp Neon Blue/Cyan), hỗ trợ cả **Chế độ Tối (Dark)** và **Chế độ Sáng (Light)**.
- **Tùy biến hiển thị & Đồ họa:** Hỗ trợ chỉnh tâm ngắm (Crosshair), độ phân giải / DPI tùy chỉnh và chi tiết texture (LOD).

---

## Yêu cầu & Quyền cần thiết

Để ứng dụng hoạt động đầy đủ, thiết bị cần:

1. **Shizuku** *(Bắt buộc)*: Cài đặt và khởi chạy dịch vụ Shizuku, sau đó cấp quyền truy cập Shizuku cho **DHA Mapper**.
2. **Hiển thị trên ứng dụng khác / Lớp phủ** (`SYSTEM_ALERT_WINDOW`) *(Bắt buộc)*: Để hiển thị các nút map phím và con trỏ chuột ảo trên màn hình game.
   - *Lưu ý trên MIUI / HyperOS:* Cần bật thêm quyền **"Hiển thị cửa sổ bật lên khi chạy nền"** để tránh bị hệ thống chặn overlay.
3. **Thông báo** (`POST_NOTIFICATIONS`) *(Khuyến nghị)*: Duy trì foreground service và hiển thị trạng thái hoạt động.
4. **Tắt tối ưu hóa pin** *(Khuyến nghị)*: Tránh hệ thống tự động đóng dịch vụ mapper khi đang chơi game.

---

## Cấu trúc thư mục

```text
.
├── app/                # Mã nguồn smali, tài nguyên XML và AndroidManifest đã decompile
├── .tools/             # Công cụ đóng gói & ký APK (apktool.jar, uber-apk-signer.jar, framework)
├── out/                # Thư mục xuất APK sau khi build và ký (bị ignore bởi Git)
├── AGENTS.md           # Quy tắc workspace (tự động git commit sau mỗi thay đổi)
└── README.md           # Tài liệu giới thiệu dự án
```

---

## Hướng dẫn Build & Cài đặt

### Yêu cầu môi trường
- **Java JDK** (đã kiểm thử với OpenJDK 25)
- **ADB (Android Debug Bridge)** (nếu cài đặt qua máy tính)

### Đóng gói và ký APK
Chạy lệnh sau tại thư mục gốc của dự án:

```powershell
java -jar .tools/apktool.jar b app -o out/DHA_Mapper_unsigned.apk -p .tools/framework
java -jar .tools/uber-apk-signer.jar --apks out/DHA_Mapper_unsigned.apk --out out
```

File APK hoàn chỉnh sau khi căn chỉnh (`zipalign`) và ký (`debugSigned`) sẽ được tạo tại:
`out/DHA_Mapper_unsigned-aligned-debugSigned.apk`

### Cài đặt qua ADB

```powershell
adb install -r out/DHA_Mapper_unsigned-aligned-debugSigned.apk
```

---

## Ghi nhận

Dự án này là bản mod/tùy biến dựa trên **K7XD Mapper Engine (`1.2.43`)**. Mọi quyền đối với engine gốc thuộc về tác giả của K7XD Studio.
