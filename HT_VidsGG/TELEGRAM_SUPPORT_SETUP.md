# Cấu hình gửi hỗ trợ trực tiếp qua Telegram

HT Vids Studio gửi phiếu hỗ trợ trực tiếp tới Telegram Bot API. Nội dung phiếu không được gửi tới hoặc lưu trong Google Sheets.

## 1. Tạo bot và lấy Bot Token

1. Mở Telegram và nhắn tin cho **@BotFather**.
2. Gửi lệnh `/newbot`, đặt tên và username cho bot.
3. Lưu Bot Token do BotFather cung cấp.

## 2. Lấy Chat ID của Admin

### Chat riêng

1. Admin mở bot vừa tạo và bấm **Start**.
2. Gửi một tin nhắn bất kỳ cho bot.
3. Gọi `https://api.telegram.org/bot<BOT_TOKEN>/getUpdates` và đọc trường `message.chat.id`.

### Nhóm hoặc supergroup

1. Thêm bot vào nhóm nhận hỗ trợ và gửi một tin nhắn trong nhóm.
2. Gọi `getUpdates` như trên. Chat ID của nhóm thường bắt đầu bằng dấu `-`.
3. Nếu nhóm bật Topics, lấy thêm `message_thread_id` của topic muốn nhận phiếu.

## 3. Tạo tệp cấu hình

Sao chép `telegram-support-config.example.json` thành `telegram-support-config.json` rồi điền thông tin thật:

```json
{
  "botToken": "1234567890:BOT_TOKEN_THAT",
  "chatId": "-1001234567890",
  "messageThreadId": 0
}
```

- Đặt tệp cạnh file chạy của ứng dụng, trong thư mục dữ liệu người dùng, hoặc tại thư mục gốc dự án khi chạy bản phát triển.
- Nếu không dùng Telegram Topics, giữ `messageThreadId` bằng `0` hoặc xóa trường này.
- Có thể cấu hình bằng biến môi trường `HT_TELEGRAM_BOT_TOKEN`, `HT_TELEGRAM_CHAT_ID` và `HT_TELEGRAM_MESSAGE_THREAD_ID`.

Không commit `telegram-support-config.json`. Tệp này đã được thêm vào `.gitignore`.

## 4. Dữ liệu được gửi

- Một tin nhắn chứa mã phiếu, tiêu đề, nội dung, mức độ, nhóm lỗi, phiên bản ứng dụng và mã máy.
- Tối đa 3 ảnh được gửi trực tiếp bằng `sendPhoto`.
- Nếu người dùng đồng ý, nhật ký đã làm sạch được gửi dưới dạng tệp JSON bằng `sendDocument`.
- Lịch sử phiếu đã gửi chỉ lưu cục bộ trong `telegram-support-history.json` của thư mục dữ liệu ứng dụng.

## Lưu ý bảo mật

Gửi trực tiếp từ ứng dụng desktop đồng nghĩa Bot Token phải có trên máy chạy ứng dụng và có thể bị trích xuất bởi người có quyền truy cập máy. Chỉ cấp cho bot quyền gửi vào nhóm hỗ trợ riêng, không cấp quyền quản trị không cần thiết và đổi token ngay nếu nghi ngờ bị lộ.
