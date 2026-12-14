# HT Vids Studio

**HT Vids Studio** là ứng dụng desktop hỗ trợ quản lý nhiều tài khoản Google và tự động hóa quy trình tạo video bằng Google Vids. Ứng dụng có thể tạo từng video hoặc xử lý hàng loạt theo chiến dịch, tự phân phối công việc, tải video và lưu kết quả về máy.

> HT Vids Studio là sản phẩm độc lập của HT Studio, không phải sản phẩm chính thức và không được Google tài trợ hoặc xác nhận.

## Tải và cài đặt

Bộ cài **7.1.7** dành cho **Windows 10/11 x64**. Mã nguồn nội bộ cũng hỗ trợ đóng gói macOS arm64/x64 và Ubuntu Linux x64.

### [TẢI HT VIDS STUDIO 7.1.7](https://media.githubusercontent.com/media/nlthieumedia-coder/HT_Studio/main/HT_VidsGG/dist/latest/HT-Vids-Studio-Setup-7.1.7-Windows-x64.exe)

- Tên bộ cài: `HT-Vids-Studio-Setup-7.1.7-Windows-x64.exe`
- SHA-256: `5B10699624204176481A0BDC57465D1E444789E70BC902F5289E282D1DB631F9`

Chạy bộ cài, chọn thư mục cài đặt rồi mở **HT Vids Studio** từ Desktop hoặc menu Start. Vì ứng dụng chưa có chứng thư Code Signing, Windows SmartScreen có thể hiển thị cảnh báo. Chỉ tiếp tục khi file được tải từ repository chính thức này và có SHA-256 trùng khớp.

Kiểm tra SHA-256 bằng PowerShell:

```powershell
Get-FileHash .\HT-Vids-Studio-Setup-7.1.7-Windows-x64.exe -Algorithm SHA256
```

## Chức năng chính

- Quản lý nhiều tài khoản Google bằng các hồ sơ trình duyệt độc lập.
- Card tài khoản cố định, có vùng xem chi tiết và cụm thao tác trực quan với loading tại đúng icon đang kiểm tra.
- Kiểm tra gói Google AI và khả năng tạo video của từng tài khoản.
- Tạo video dọc `9:16` hoặc ngang `16:9`, độ phân giải 720p hoặc 1080p.
- Hỗ trợ thời lượng từ **5 đến 30 giây** với tối đa hai lượt Extend.
- Tự nhận diện thời lượng trong prompt từ nhiều cách viết Việt/Anh, nhãn `Duration`, tiền tố như `12s |`, timeline và mốc thời gian dạng đồng hồ.
- Xóa watermark Gemini theo từng frame bằng engine Reverse Alpha/ONNX cục bộ; tự dùng FFmpeg dự phòng khi không nhận diện được logo.
- Gửi tối đa ba ảnh tham chiếu cho từng video.
- Tạo video hàng loạt theo chiến dịch và hàng đợi FIFO.
- Thư mục tổng chỉ dùng `Tên chiến dịch`; mỗi task dùng thư mục con `Tên chiến dịch_DD_MM_số thứ tự`, từ 1 đến n.
- Tự phân phối task cho các tài khoản phù hợp và đang sẵn sàng.
- Theo dõi tiến độ, chạy lại task lỗi và tải video MP4 về máy.
- Nhận prompt và ảnh từ Video Factory qua API. Xem [hướng dẫn tích hợp](HUONG_DAN_SU_DUNG.md#14-api).
- Ghép toàn bộ video đã hoàn thành trong một chiến dịch theo đúng thứ tự số thành một file MP4 dài.
- Xóa toàn bộ task trong hàng đợi bằng một thao tác; task đang chạy được dừng an toàn và video đã hoàn thành vẫn được giữ.
- Dùng Gemini hoặc OpenAI để phân tích ảnh và viết caption, hashtag.
- Tự kiểm tra, tải và cài đặt phiên bản mới từ GitHub ngay trong ứng dụng.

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
2. Tạo hoặc mở một chiến dịch. Thư mục tổng của chiến dịch mới chỉ mang tên chiến dịch, không kèm ngày.
3. Thêm từng dòng video với prompt, ảnh và cấu hình riêng.
4. Áp dụng cài đặt mặc định cho nhiều dòng nếu cần.
5. Bấm **Tạo video** để chạy ngay hoặc **Thêm vào hàng đợi**.
6. Có thể dừng, hủy hoặc chạy lại riêng từng task. Mỗi task mới có thư mục `Tên chiến dịch_DD_MM_số thứ tự`, đánh số từ 1 đến n.

### 5. Ghép video chiến dịch

1. Mở tab **Ghép video** và chọn một chiến dịch.
2. Kiểm tra danh sách đã được sắp theo thứ tự `1, 2, 3...` và các cảnh báo video thiếu.
3. Nếu muốn tiếp tục khi thiếu một số đoạn, bật **Bỏ qua video thiếu**.
4. Đặt tên file rồi bấm **Ghép video**. Kết quả được lưu trong thư mục gốc của chiến dịch.

Ứng dụng tự chuẩn hóa kích thước và FPS theo cấu hình chiến dịch, giữ âm thanh gốc và chèn khoảng lặng cho đoạn không có audio.

### 6. Viết caption bằng AI

1. Mở phần cài đặt caption trong ứng dụng.
2. Chọn Gemini hoặc OpenAI và nhập API key cá nhân.
3. Chọn model khả dụng.
4. Tại video hoặc dòng chiến dịch, bấm tạo caption.
5. Kiểm tra, chỉnh sửa caption và hashtag trước khi sử dụng.

API key được lưu bằng cơ chế bảo vệ của Windows trên máy đang sử dụng. Xem thêm [hướng dẫn dùng Gemini viết caption](GEMINI_CAPTION_GUIDE.md).

## Cập nhật ứng dụng

Ứng dụng kiểm tra file `update-info.json` trên GitHub khi khởi động và định kỳ trong quá trình sử dụng. Khi có phiên bản mới, ứng dụng sẽ:

1. Hiển thị phiên bản và nội dung thay đổi.
2. Tải bộ cài từ kho GitHub trong nền, không mở trình duyệt.
3. Kiểm tra SHA-256 của file vừa tải.
4. Thông báo khi bộ cài đã sẵn sàng.
5. Đóng phiên bản cũ và cài đặt phiên bản mới sau khi người dùng xác nhận.

Bạn cũng có thể bấm **Kiểm tra phiên bản** ở cuối thanh bên để kiểm tra thủ công.

## Nơi lưu dữ liệu

- Video mặc định: `Downloads\HT Vids Studio`.
- Chiến dịch tạo từ phiên bản 7.1.2 có thư mục tổng `Tên chiến dịch`; mỗi task nằm trong thư mục `Tên chiến dịch_DD_MM_số thứ tự`. Video và caption cùng tên với thư mục task, ví dụ `Tên chiến dịch_DD_MM_số thứ tự.mp4` và `.txt`. Chiến dịch cũ không bị tự động đổi đường dẫn.
- Profile đăng nhập, cấu hình và trạng thái ứng dụng được lưu cục bộ trên máy.
- Bộ cài không chứa tài khoản, mật khẩu, cookie, ảnh hoặc video của máy phát triển.

## Yêu cầu hệ thống

- Windows 10 hoặc Windows 11 x64.
- Google Chrome hoặc Microsoft Edge.
- Kết nối Internet ổn định.
- Tài khoản Google có quyền sử dụng Google Vids và tính năng AI tương ứng.
- Dung lượng trống đủ cho dữ liệu tạm và video đầu ra.

Với bản nội bộ macOS/Linux, xem [hướng dẫn đóng gói và kiểm thử](MACOS_LINUX_BUILD.md). Profile Chrome và dữ liệu mã hóa không được sao chép giữa các hệ điều hành.

## Xử lý sự cố nhanh

| Hiện tượng | Cách xử lý |
| --- | --- |
| Không kích hoạt được key | Kiểm tra Internet, HWID và key được cấp cho đúng máy. |
| Tài khoản yêu cầu đăng nhập | Mở trình duyệt từ đúng tài khoản trong ứng dụng, đăng nhập rồi đóng cửa sổ. |
| Kiểm tra gói hoặc lượt bị timeout | Kiểm tra mạng, mở lại profile và thử lại sau khi Google Vids tải xong. |
| Task không chạy | Kiểm tra tài khoản đang bật, còn lượt và hỗ trợ đúng cấu hình video. |
| Không nhập prompt hoặc ảnh | Mở chi tiết lỗi, kiểm tra profile đăng nhập rồi chạy lại task. |
| Không tìm thấy video | Kiểm tra Kho video, thư mục chiến dịch và thư mục đầu ra. |
| Không tải được cập nhật | Kiểm tra máy có truy cập được `raw.githubusercontent.com` và `media.githubusercontent.com`. |

## Hướng dẫn chi tiết và hỗ trợ

- [Hướng dẫn sử dụng đầy đủ](HUONG_DAN_SU_DUNG.md)
- [Hướng dẫn dùng Gemini viết caption](GEMINI_CAPTION_GUIDE.md)
- Kênh Zalo và Telegram hỗ trợ được hiển thị trực tiếp trong ứng dụng.
- Phiếu hỗ trợ có thể gửi thẳng tới Telegram của Admin, kèm ảnh và nhật ký đã làm sạch. Xem [hướng dẫn cấu hình Telegram](TELEGRAM_SUPPORT_SETUP.md).

Khi báo lỗi, nên gửi mô tả thao tác, ảnh chụp và file chẩn đoán do ứng dụng tạo. Không gửi mật khẩu, cookie hoặc API key.

## Giấy phép

Đây là phần mềm thương mại, bảo lưu mọi quyền. Không được sao chép, bán lại, dịch ngược hoặc phân phối lại khi chưa có sự cho phép bằng văn bản của HT Studio.
