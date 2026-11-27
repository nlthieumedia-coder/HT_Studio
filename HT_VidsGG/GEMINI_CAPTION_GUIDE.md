# Hướng dẫn dùng Gemini viết caption

## 1. Tạo Gemini API key

1. Mở Google AI Studio tại `https://aistudio.google.com/apikey`.
2. Đăng nhập tài khoản Google dùng cho Gemini API.
3. Chọn **Create API key**, chọn hoặc tạo Google Cloud project rồi sao chép key.
4. Không gửi key cho người khác và không chèn key vào prompt hoặc tên chiến dịch.

## 2. Cấu hình trong HT Vids Studio

1. Mở HT Vids Studio.
2. Ở cuối thanh bên, bấm **Gemini / OpenAI**.
3. Chọn nhà cung cấp **Gemini**.
4. Dán API key, sau đó bấm **Kiểm tra API & tải model**.
5. Chọn một model Gemini hỗ trợ `generateContent`. Ưu tiên model Flash đa phương thức có trong danh sách tài khoản.
6. Chọn nền tảng, ngôn ngữ, giọng văn, số hashtag, emoji và CTA.
7. Bấm **Lưu cấu hình**.

API key được mã hóa bằng kho bảo mật của Windows và chỉ dùng trên máy đang cấu hình. Key không được lưu trong file chiến dịch hay gửi đến máy chủ bản quyền.

## 3. Phân tích ảnh và tạo caption

1. Trong **Tạo hàng loạt**, nhập prompt hoặc câu chuyện cho task.
2. Bấm **Thêm ảnh** để chọn tối đa 3 ảnh JPG, PNG hoặc WEBP, tối đa 10 MB mỗi ảnh.
3. Bấm **✨ Caption** ở một dòng, hoặc chọn nhiều dòng rồi bấm **✨ Viết caption**.
4. Gemini nhận prompt và ảnh trong cùng một yêu cầu, phân tích chủ thể, bối cảnh, hành động và cảm xúc rồi trả về:
   - Caption hoàn chỉnh;
   - Hashtag;
   - Tóm tắt nội dung nhìn thấy trong ảnh.
5. Kiểm tra và sửa caption trực tiếp trong cột **Caption AI** trước khi chạy task.

Khi task tạo video hoàn tất, nội dung cuối cùng được lưu vào `caption.txt` trong thư mục riêng của task.

## 4. Xử lý lỗi thường gặp

- **API key không hợp lệ:** tạo key mới trong Google AI Studio và kiểm tra lại.
- **Không có model phù hợp:** chọn project đã bật Gemini API hoặc kiểm tra giới hạn khu vực/tài khoản.
- **HTTP 429 / giới hạn lượt gọi:** chờ hạn mức được làm mới hoặc bật thanh toán cho project API.
- **Ảnh không được phân tích:** dùng JPG, PNG hoặc WEBP; bảo đảm ảnh còn tồn tại và nhỏ hơn 10 MB.
- **Caption chưa đúng:** sửa prompt thành phần mô tả câu chuyện/người xem cần hiểu, rồi bấm tạo lại.

