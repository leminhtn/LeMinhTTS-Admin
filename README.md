# Admin Le Minh TTS

Ứng dụng di động (Flutter) dành cho quản trị viên hệ thống **LeMinhTTS**, kết nối trực tiếp với Firebase Realtime Database để quản lý thiết bị, cấp phép bản quyền và theo dõi trạng thái hoạt động.

## Cấu trúc thư mục

```text
LeMinhTTS_Admin/
├── assets/
│   └── images/          # Logo và tài nguyên hình ảnh ứng dụng
├── lib/
│   ├── main.dart        # Điểm khởi chạy ứng dụng
│   ├── models/          # Mô hình dữ liệu (DeviceModel)
│   ├── screens/         # Các màn hình (Khóa PIN, Danh sách máy, Cài đặt)
│   └── services/        # Dịch vụ Firebase & kiểm tra cập nhật
├── scripts/
│   └── build_apk.bat    # Script tự động build APK kèm số phiên bản
├── test/                # Kiểm thử tự động
├── android/             # Cấu hình Android
├── ios/                 # Cấu hình iOS
├── web/                 # Cấu hình Web
├── windows/             # Cấu hình Windows
├── pubspec.yaml         # Khai báo thư viện, assets và phiên bản
└── README.md
```

## Đóng gói bản phát hành (APK)

Chạy script tự động:

```bat
scripts\build_apk.bat
```

File APK sau khi build sẽ được đặt gọn gàng tại `dist/LeMinhTTS_Admin V<version>.apk` và tự động sao chép sang `../LeMinhTTS_Filecaidat/`.
