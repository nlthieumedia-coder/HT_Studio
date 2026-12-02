# HT Vids Studio

**HT Vids Studio** là ứng dụng Windows hỗ trợ quản lý nhiều tài khoản Google và tự động hóa quy trình tạo video bằng Google Vids. Ứng dụng có thể tạo từng video hoặc xử lý hàng loạt theo chiến dịch, tự phân phối công việc, tải video và lưu kết quả về máy.

> HT Vids Studio là sản phẩm độc lập của HT Studio, không phải sản phẩm chính thức và không được Google tài trợ hoặc xác nhận.

## Tải và cài đặt

Phiên bản hiện tại: **7.0.2** dành cho **Windows 10/11 x64**.

### [TẢI HT VIDS STUDIO 7.0.2](https://media.githubusercontent.com/media/nlthieumedia-coder/HT_Studio/main/HT_VidsGG/dist/latest/HT-Vids-Studio-Setup-7.0.2-Windows-x64.exe)

- Tên bộ cài: `HT-Vids-Studio-Setup-7.0.2-Windows-x64.exe`
- SHA-256: `4522C86A6BB529E0D6E0631DBBE52BE45FE255056B3B51C30FAFC5605F10DE0D`

Chạy bộ cài, chọn thư mục cài đặt rồi mở **HT Vids Studio** từ Desktop hoặc menu Start. Vì ứng dụng chưa có chứng thư Code Signing, Windows SmartScreen có thể hiển thị cảnh báo. Chỉ tiếp tục khi file được tải từ repository chính thức này và có SHA-256 trùng khớp.

Kiểm tra SHA-256 bằng PowerShell:

```powershell
Get-FileHash .\HT-Vids-Studio-Setup-7.0.2-Windows-x64.exe -Algorithm SHA256
```

## Chức năng chính

- Quản lý nhiều tài khoản Google bằng các hồ sơ trình duyệt độc lập.
- Card tài khoản cố định, có vùng xem chi tiết và cụm thao tác trực quan với loading tại đúng icon đang kiểm tra.
- Kiểm tra gói Google AI và khả năng tạo video của từng tài khoản.
- Tạo video dọc `9:16` hoặc ngang `16:9`, độ phân giải 720p hoặc 1080p.
- Hỗ trợ thời lượng từ **5 đến 30 giây** với tối đa hai lượt Extend.
- Xóa watermark Gemini theo từng frame bằng engine Reverse Alpha/ONNX cục bộ; tự dùng FFmpeg dự phòng khi không nhận diện được logo.
- Gửi tối đa ba ảnh tham chiếu cho từng video.
- Tạo video hàng loạt theo chiến dịch và hàng đợi FIFO.
- Lưu chiến dịch theo dạng `Tên chiến dịch_DD_MM`; mỗi task có thư mục `Tên chiến dịch_DD_MM_số thứ tự` riêng.
- Tự phân phối task cho các tài khoản phù hợp và đang sẵn sàng.
- Theo dõi tiến độ, chạy lại task lỗi và tải video MP4 về máy.
- Xóa toàn bộ task trong hàng đợi bằng một thao tác; task đang chạy được dừng an toàn và video đã hoàn thành vẫn được giữ.
- Dùng Gemini hoặc OpenAI để phân tích ảnh và viết caption, hashtag.
- Tự kiểm tra, tải và cài đặt phiên bản mới từ GitHub ngay trong ứng dụng.
- Có nút **Liên hệ Admin** trong popup cập nhật để nhận bộ cài thủ công khi GitHub gặp sự cố.
- Cung cấp API điều khiển từ xa `/api/v1` để hệ thống khác gửi task, theo dõi trạng thái và tải MP4 qua token bảo mật.

## Bắt đầu sử dụng

### 1. Kích hoạt bản quyền

1. Mở ứng dụng để xem **Mã phần cứng máy tính (HWID)**.
2. Sao chép HWID và gửi cho HT Studio để nhận key tương ứng.
3. Dán key vào ô **Mã key bản quyền**.
4. Bấm **Kích hoạt và vào ứng dụng**.

Mỗi key chỉ dùng cho một máy. Không chia sẻ key công khai và không dùng key trên máy có HWID khác.

Key được HT Studio cấp và quản lý trực tiếp trong Google Sheets. Ứng dụng xác minh key với Google Apps Script; người dùng không cần cài hoặc sử dụng ứng dụng quản trị riêng.

### 2. Thêm tài khoản Google

1. Mở tab **Tài khoản**.
2. Thêm tài khoản hoặc nhập danh sách tài khoản.
3. Mở trình duyệt của đúng tài khoản từ ứng dụng.
4. Hoàn tất đăng nhập và xác minh hai bước nếu có.
5. Đóng cửa sổ trình duyệt để ứng dụng lưu phiên đăng nhập.
6. Dùng **Kiểm tra gói** và **Kiểm tra lượt** trước khi tạo video.

Mỗi tài khoản có một profile riêng. Không sao chép profile, cookie hoặc dữ liệu đăng nhập giữa các máy.

### 3. Tạo một video

1. Mở tab **Tạo video**.
2. Nhập prompt chính và prompt Extend nếu video dài hơn 15 giây.
3. Chọn tỷ lệ, độ phân giải và thời lượng từ 5–30 giây.
4. Thêm tối đa ba ảnh tham chiếu nếu cần.
5. Chọn tài khoản hoặc để ứng dụng tự phân phối.
6. Bấm **Tạo video & tải xuống**.
7. Theo dõi tiến độ trong **Hàng đợi** và xem kết quả tại **Kho video**.

### 4. Tạo video hàng loạt

1. Mở tab **Tạo video hàng loạt**.
2. Tạo hoặc mở một chiến dịch. Chiến dịch mới được lưu theo dạng `Tên chiến dịch_DD_MM`.
3. Thêm từng dòng video với prompt, ảnh và cấu hình riêng.
4. Áp dụng cài đặt mặc định cho nhiều dòng nếu cần.
5. Bấm **Tạo video** để chạy ngay hoặc **Thêm vào hàng đợi**.
6. Có thể dừng, hủy hoặc chạy lại riêng từng task. Mỗi task có thư mục `Tên chiến dịch_DD_MM_số thứ tự`, từ 1 đến n.

### 5. Viết caption bằng AI

1. Mở phần cài đặt caption trong ứng dụng.
2. Chọn Gemini hoặc OpenAI và nhập API key cá nhân.
3. Chọn model khả dụng.
4. Tại video hoặc dòng chiến dịch, bấm tạo caption.
5. Kiểm tra, chỉnh sửa caption và hashtag trước khi sử dụng.

API key được lưu bằng cơ chế bảo vệ của Windows trên máy đang sử dụng.

### 6. API điều khiển từ xa

1. Mở **API điều khiển** ở cuối thanh bên.
2. Bật API, chọn chỉ nghe `127.0.0.1` hoặc mạng LAN và đặt cổng (mặc định `8790`).
3. Bấm **Tạo token mới** và lưu token ngay khi ứng dụng hiển thị lần đầu.
4. Hệ thống gửi lệnh dùng endpoint gốc `http://<máy-Windows>:8790/api/v1` và header `Authorization: Bearer <token>`.
5. Không mở trực tiếp cổng API ra Internet; dùng mạng riêng hoặc Cloudflare Tunnel có kiểm soát.

Xem ví dụ `curl`, endpoint task, callback và tải MP4 trong [hướng dẫn sử dụng đầy đủ](HUONG_DAN_SU_DUNG.md#13-api).

## Cập nhật ứng dụng

Ứng dụng kiểm tra file `update-info.json` trên GitHub khi khởi động và định kỳ trong quá trình sử dụng. Khi có phiên bản mới, ứng dụng sẽ:

1. Hiển thị phiên bản và nội dung thay đổi.
2. Tải bộ cài từ kho GitHub trong nền, không mở trình duyệt.
3. Kiểm tra SHA-256 của file vừa tải.
4. Thông báo khi bộ cài đã sẵn sàng.
5. Đóng phiên bản cũ và cài đặt phiên bản mới sau khi người dùng xác nhận.

Nếu GitHub không hoạt động hoặc tải tự động thất bại, bấm **Liên hệ Admin** ngay trên popup cập nhật để mở Telegram `@NLTH_MEDIA` và nhận bộ cài thủ công. Khi GitHub hoạt động bình thường, tiếp tục dùng **Tải & cập nhật ngay** như trước.

Bạn cũng có thể bấm **Kiểm tra phiên bản** ở cuối thanh bên để kiểm tra thủ công.

## Nơi lưu dữ liệu

- Video mặc định: `Downloads\HT Vids Studio`.
- Mỗi chiến dịch có thư mục `Tên chiến dịch_DD_MM`; từng task nằm trong thư mục con `Tên chiến dịch_DD_MM_số thứ tự` chứa `video.mp4`, `caption.txt` và ảnh tham chiếu.
- Profile đăng nhập, cấu hình và trạng thái ứng dụng được lưu cục bộ trên máy.
- Bộ cài không chứa tài khoản, mật khẩu, cookie, ảnh hoặc video của máy phát triển.

## Yêu cầu hệ thống

- Windows 10 hoặc Windows 11 x64.
- Google Chrome hoặc Microsoft Edge.
- Kết nối Internet ổn định.
- Tài khoản Google có quyền sử dụng Google Vids và tính năng AI tương ứng.
- Dung lượng trống đủ cho dữ liệu tạm và video đầu ra.

## Xử lý sự cố nhanh

| Hiện tượng | Cách xử lý |
| --- | --- |
| Không kích hoạt được key | Kiểm tra Internet, HWID và key được cấp cho đúng máy. |
| Tài khoản yêu cầu đăng nhập | Mở trình duyệt từ đúng tài khoản trong ứng dụng, đăng nhập rồi đóng cửa sổ. |
| Kiểm tra gói hoặc lượt bị timeout | Kiểm tra mạng, mở lại profile và thử lại sau khi Google Vids tải xong. |
| Task không chạy | Kiểm tra tài khoản đang bật, còn lượt và hỗ trợ đúng cấu hình video. |
| Không nhập prompt hoặc ảnh | Mở chi tiết lỗi, kiểm tra profile đăng nhập rồi chạy lại task. |
| Không tìm thấy video | Kiểm tra Kho video, thư mục chiến dịch và thư mục đầu ra. |
| Không tải được cập nhật | Thử lại sau khi kiểm tra mạng. Nếu GitHub gặp sự cố, bấm **Liên hệ Admin** trên popup để nhận bộ cài thủ công qua Telegram. |

## Hỗ trợ

- [Hướng dẫn sử dụng đầy đủ](HUONG_DAN_SU_DUNG.md)
- Kênh Zalo và Telegram hỗ trợ được hiển thị trực tiếp trong ứng dụng.
- Phiếu hỗ trợ có thể gửi thẳng tới Telegram của Admin, kèm ảnh và nhật ký đã làm sạch.

Khi báo lỗi, nên gửi mô tả thao tác, ảnh chụp và file chẩn đoán do ứng dụng tạo. Không gửi mật khẩu, cookie hoặc API key.

## Giấy phép

Đây là phần mềm thương mại, bảo lưu mọi quyền. Không được sao chép, bán lại, dịch ngược hoặc phân phối lại khi chưa có sự cho phép bằng văn bản của HT Studio.
