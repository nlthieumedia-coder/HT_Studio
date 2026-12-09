# Đóng gói nội bộ HT Vids Studio cho macOS và Linux

Mã nguồn hiện hỗ trợ các target:

- Windows 10/11 x64: NSIS/portable như trước.
- macOS 13+ arm64 (Apple Silicon) và x64 (Intel): DMG + ZIP.
- Ubuntu 22.04/24.04 x64: AppImage.

Không dùng `node_modules` được chép từ hệ điều hành khác. Luôn chạy `npm ci` trên đúng máy build để `electron`, `ffmpeg-static` và các binary native khớp nền tảng/CPU.

## macOS

Yêu cầu:

- Máy Mac tương ứng với kiến trúc cần build.
- Node.js 24 và npm.
- Google Chrome Stable trong `/Applications`.

Build Apple Silicon:

```bash
npm ci
npm test
npm run desktop:mac:arm64
```

Build Intel:

```bash
npm ci
npm test
npm run desktop:mac:x64
```

Artifact nằm tại `dist/mac-arm64` hoặc `dist/mac-x64`. Bản nội bộ hiện không ký và không notarize. Khi máy nhận file chặn lần mở đầu, dùng Privacy & Security → Open Anyway hoặc:

```bash
xattr -dr com.apple.quarantine "/Applications/HT Vids Studio.app"
```

Mỗi máy Mac cần kích hoạt và đăng nhập Google lại; không sao chép file `.secure.json` hoặc profile từ Windows.

## Linux

Yêu cầu khuyến nghị cho Ubuntu:

```bash
sudo apt update
sudo apt install -y libsecret-1-0 gnome-keyring zip
```

Cài Google Chrome Stable, sau đó build:

```bash
npm ci
npm test
npm run desktop:linux
chmod +x dist/linux-x64/*.AppImage
```

Nên đặt AppImage tại `~/Applications`. Nếu preflight báo backend `basic_text`, mở khóa GNOME Keyring trước khi lưu mật khẩu, khóa 2FA hoặc API key.

## Cập nhật đa nền tảng

Manifest mới có thể giữ trường Windows cũ và bổ sung `artifacts`:

```json
{
  "latestVersion": "7.2.0",
  "minimumSupportedVersion": "7.1.4",
  "downloadUrl": "https://.../HT-Vids-Studio-Setup-7.2.0-Windows-x64.exe",
  "sha256": "WINDOWS_SHA256",
  "artifacts": {
    "darwin-arm64": {
      "downloadUrl": "https://.../HT-Vids-Studio-7.2.0-macOS-arm64.dmg",
      "sha256": "MAC_ARM64_SHA256"
    },
    "darwin-x64": {
      "downloadUrl": "https://.../HT-Vids-Studio-7.2.0-macOS-x64.dmg",
      "sha256": "MAC_X64_SHA256"
    },
    "linux-x64": {
      "downloadUrl": "https://.../HT-Vids-Studio-7.2.0-Linux-x64.AppImage",
      "sha256": "LINUX_SHA256"
    }
  }
}
```

Windows tiếp tục cài im lặng. macOS mở DMG đã tải; Linux mở thư mục chứa AppImage đã xác minh để người dùng thay bản đang dùng. Khi có Developer ID cho macOS mới nên bật tự thay thế và khởi động lại hoàn toàn tự động.

## Checklist trước khi lưu hành

1. Chạy toàn bộ test trên đúng hệ điều hành.
2. Mở app và chạy Kiểm tra hệ thống.
3. Kích hoạt license, đóng/mở app và kiểm tra license còn hợp lệ.
4. Thêm một tài khoản, đăng nhập Chrome và tạo video 5–10 giây.
5. Kiểm tra tải video, xóa watermark và ghép chiến dịch.
6. Kiểm tra SHA-256 của artifact.
7. Thử cập nhật từ bản liền trước bằng manifest nội bộ.
