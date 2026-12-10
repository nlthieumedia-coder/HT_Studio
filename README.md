
# HT Studio

**HT Studio** là bộ công cụ Windows do HT Studio phát triển nhằm hỗ trợ quản lý nội dung, tự động hóa quy trình làm việc và khai thác các nền tảng sáng tạo số. Mỗi sản phẩm trong repository này là một dự án độc lập, có bộ cài, hướng dẫn sử dụng và phiên bản phát hành riêng.

> Các ứng dụng HT Studio là sản phẩm độc lập, không phải sản phẩm chính thức và không được Google, Meta, TikTok hoặc các nền tảng được nhắc đến tài trợ hay xác nhận. Người dùng chịu trách nhiệm tuân thủ điều khoản của nền tảng và chỉ xử lý nội dung mình sở hữu hoặc được phép sử dụng.

## Tải nhanh cho Windows

| Sản phẩm | Phiên bản | Tải bộ cài | SHA-256 |
| --- | ---: | --- | --- |
| **HT Vids Studio** | 7.1.5 | [Tải `HT-Vids-Studio-Setup-7.1.5-Windows-x64.exe`](https://media.githubusercontent.com/media/nlthieumedia-coder/HT_Studio/main/HT_VidsGG/dist/latest/HT-Vids-Studio-Setup-7.1.5-Windows-x64.exe) | `D7665BB9D8947D043BBCD88B1A915B25EE5C0FC2429205B0DEA615B39E572550` |
| **HT PageNew** | 1.0.3 | [Tải `HT-PageNew-Setup-1.0.3-Windows-x64.exe`](https://media.githubusercontent.com/media/nlthieumedia-coder/HT_Studio/main/HT_PageNew/release/HT-PageNew-Setup-1.0.3-Windows-x64.exe) | `E8C887E08BDDE1F2C8CBD84F2E097C20BDABEE2B708D89683849B679B24278BB` |
| **HT Downloader** | 2.0.4 | [Tải `install.exe`](https://media.githubusercontent.com/media/nlthieumedia-coder/HT_Studio/main/HT_Downloader/Setup/install.exe) | `8CF382386183B7AD98B0DC478E5D379D6B213060BF02D6542B0331A60DD2278C` |

Các bộ cài hiện dành cho **Windows 10/11 64-bit**. Hãy tải đúng file từ bảng trên hoặc từ thư mục dự án tương ứng trong repository này.

## Cách tìm và tải bộ cài trên GitHub

### Cách 1: dùng liên kết tải nhanh

1. Chọn sản phẩm trong bảng **Tải nhanh cho Windows**.
2. Bấm vào tên bộ cài.
3. Trình duyệt sẽ tải file trực tiếp từ kho phát hành của HT Studio.
4. Sau khi tải xong, kiểm tra SHA-256 nếu cần rồi chạy bộ cài.

### Cách 2: mở theo đường dẫn trong repository

- HT Vids Studio: `HT_VidsGG/dist/latest/HT-Vids-Studio-Setup-7.1.5-Windows-x64.exe`
- HT PageNew: `HT_PageNew/release/HT-PageNew-Setup-1.0.3-Windows-x64.exe`
- HT Downloader: `HT_Downloader/Setup/install.exe`

Tại GitHub, mở thư mục tương ứng, chọn file bộ cài rồi bấm **Download raw file**. Những bộ cài có dung lượng lớn được lưu bằng Git LFS nên GitHub có thể không hiển thị bản xem trước; hãy dùng liên kết tải trực tiếp ở phía trên.

Kiểm tra mã SHA-256 bằng PowerShell:

```powershell
Get-FileHash .\Ten-Bo-Cai.exe -Algorithm SHA256
```

Giá trị `Hash` phải trùng với mã SHA-256 được công bố trong bảng tải xuống hoặc README của dự án.

## Các dự án con

### HT Vids Studio

Ứng dụng quản lý nhiều tài khoản Google và tự động hóa quy trình tạo video bằng Google Vids. Sản phẩm hỗ trợ tạo video đơn lẻ hoặc hàng loạt, prompt, ảnh tham chiếu, nhiều tỷ lệ và độ phân giải, Extend, tải video về máy, cùng công cụ Gemini/OpenAI để phân tích ảnh và viết caption. Phiên bản 7.1.5 mở rộng tự nhận diện thời lượng trong prompt từ nhiều cách viết tiếng Việt, tiếng Anh và timeline.

- Thư mục dự án: [`HT_VidsGG`](./HT_VidsGG/)
- Hướng dẫn chi tiết: [README HT Vids Studio](./HT_VidsGG/README.md)
- Cập nhật phiên bản mới trực tiếp từ GitHub trong ứng dụng.
- Key bản quyền được cấp theo HWID và xác minh qua hệ thống Google Sheets của HT Studio.

### HT PageNew

Ứng dụng dùng các hồ sơ Chromium độc lập để quản lý phiên Facebook Feed/Reels, Fanpage và lịch chạy. Sản phẩm hỗ trợ nhiều profile, proxy, chạy theo lịch, điều khiển hoặc nhận thông báo qua Telegram và cập nhật phiên bản trong ứng dụng.

- Thư mục dự án: [`HT_PageNew`](./HT_PageNew/)
- Hướng dẫn chi tiết: [README HT PageNew](./HT_PageNew/README.md)

### HT Downloader

Ứng dụng quét, quản lý và tải video từ nhiều nền tảng như TikTok, YouTube, Facebook, Instagram, X/Twitter, Reddit, Douyin và Bilibili. Sản phẩm hỗ trợ tải hàng loạt, lựa chọn chất lượng, quản lý tiến trình và lưu phiên đăng nhập cục bộ khi cần.

- Thư mục dự án: [`HT_Downloader`](./HT_Downloader/)
- Hướng dẫn chi tiết: [README HT Downloader](./HT_Downloader/README.md)
- Hướng dẫn sử dụng đầy đủ: [HUONG_DAN_SU_DUNG.md](./HT_Downloader/HUONG_DAN_SU_DUNG.md)

## Cài đặt và cập nhật

1. Đóng phiên bản cũ của ứng dụng trước khi cài đặt nếu trình cài yêu cầu.
2. Chạy file `.exe` vừa tải và làm theo hướng dẫn trên màn hình.
3. Windows SmartScreen có thể cảnh báo vì một số bản phát hành chưa có chứng thư Code Signing. Chỉ tiếp tục khi file được tải từ repository chính thức và có SHA-256 trùng khớp.
4. Với sản phẩm yêu cầu bản quyền, mở ứng dụng, sao chép HWID và gửi cho HT Studio để nhận key phù hợp.
5. Các ứng dụng có chức năng cập nhật sẽ tự kiểm tra GitHub và thông báo khi có phiên bản mới.

## Hỗ trợ

Mỗi dự án có README và hướng dẫn riêng. Khi cần hỗ trợ, hãy cung cấp:

- Tên ứng dụng và phiên bản đang dùng.
- Mô tả thao tác dẫn đến lỗi.
- Ảnh chụp màn hình hoặc file chẩn đoán nếu ứng dụng có tạo.
- Không gửi mật khẩu, cookie, mã xác minh hai bước hoặc API key cá nhân.

## Liên hệ

- **Người sản xuất:** Nguyễn Lê Trung Hiếu
- **Đơn vị phát triển:** HT Studio
- **Điện thoại/Zalo:** 0357 642 647

## Bản quyền

Các sản phẩm thương mại của HT Studio được bảo lưu mọi quyền. Không sao chép, bán lại, dịch ngược hoặc phân phối lại khi chưa có sự cho phép bằng văn bản của HT Studio.
