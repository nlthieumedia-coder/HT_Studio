# CẨM NANG HƯỚNG DẪN SỬ DỤNG - HT VIDS STUDIO (GOOGLE VIDS AUTOMATION)

Chào mừng bạn đến với **HT Vids Studio** – Công cụ tự động hóa sáng tạo video AI chuyên nghiệp trên nền tảng **Google Vids (Google Veo AI)**.

Tài liệu này được tích hợp trực tiếp vào nút **Hướng dẫn** trên giao diện ứng dụng và được lưu trữ tại file này để bạn tra cứu nhanh.

---

## MỤC LỤC
1. [Bắt Đầu Nhanh (Quy trình 4 bước tạo video đầu tiên)](#1-bắt-đầu-nhanh-4-bước-tạo-video-đầu-tiên)
2. [Quản Lý Tài Khoản Google & Tự Động Đăng Nhập 2FA](#2-quản-lý-tài-khoản-google--tự-động-đăng-nhập-2fa)
3. [Nghệ Thuật Viết Prompt & Dùng Ảnh Tham Chiếu (@Image)](#3-nghệ-thuật-viết-prompt--dùng-ảnh-tham-chiếu-image)
4. [Kỹ Thuật Nối Cảnh Extend Mở Rộng 20 Giây](#4-kỹ-thuật-nối-cảnh-extend-mở-rộng-20-giây)
5. [Tạo Video Hàng Loạt Theo Chiến Dịch](#5-tạo-video-hàng-loạt-theo-chiến-dịch)
6. [Quản Lý Hàng Đợi Đa Luồng (Queue Automation)](#6-quản-lý-hàng-đợi-đa-luồng-queue-automation)
7. [Tự Động Xóa Watermark AI](#7-tự-động-xóa-watermark-ai)
8. [Kho Video & Quản Lý File Đầu Ra](#8-kho-video--quản-lý-file-đầu-ra)
9. [Ghép Video Chiến Dịch](#9-ghép-video-chiến-dịch)
10. [Nút Chuông Thông Báo & Xử Lý Nhanh Task Lỗi](#10-nút-chuông-thông-báo--xử-lý-nhanh-task-lỗi)
11. [Câu Hỏi Thường Gặp & Xử Lý Sự Cố (FAQ)](#11-câu-hỏi-thường-gặp--xử-lý-sự-cố-faq)
12. [Gửi Phiếu Hỗ Trợ Qua Telegram](#12-gửi-phiếu-hỗ-trợ-qua-telegram)
13. [Kênh Kết Nối & Hỗ Trợ Kỹ Thuật Trực Tiếp](#13-kênh-kết-nối--hỗ-trợ-kỹ-thuật-trực-tiếp)

---

## 1. BẮT ĐẦU NHANH (4 BƯỚC TẠO VIDEO ĐẦU TIÊN)

Thiết lập video hoàn chỉnh dài đến 30 giây với tối đa hai lượt Extend:

- **Bước 1: Chuẩn bị tài khoản Google AI**
  - Vào tab **Tài khoản** trên thanh menu bên trái.
  - Thêm tài khoản Google đã kích hoạt gói Google Vids / Gemini Advanced.
  - Bấm **Mở Chrome** để đăng nhập lần đầu tiên. Đóng Chrome khi hoàn tất để ứng dụng ghi nhớ phiên.
- **Bước 2: Chuẩn bị ảnh tham chiếu (Tùy chọn)**
  - Chuyển sang tab **Tạo video**.
  - Kéo thả hoặc chọn tối đa 3 ảnh nhân vật/sản phẩm (JPG/PNG). Hệ thống sẽ tự gán nhãn: `@Image1`, `@Image2`, `@Image3`.
- **Bước 3: Soạn kịch bản & Cấu hình video**
  - Chọn nhanh 5s, 10s, 15s, 20s, 30s hoặc nhập một số nguyên **tùy chỉnh từ 5 đến 30 giây**. Ứng dụng cấu hình đúng số giây này trên Google Vids.
  - Có thể ghi thời lượng ngay trong prompt, ví dụ `12s | nội dung...`, `Thời lượng: 12 giây`, `Create a 12-second video` hoặc timeline `0–12s`. Ứng dụng tự nhận diện và đồng bộ cấu hình; nếu nhiều tổng thời lượng mâu thuẫn, ứng dụng yêu cầu sửa prompt.
  - Với video **5–15 giây**, chỉ cần nhập kịch bản vào ô Prompt ban đầu. Ứng dụng tự kéo thanh thời lượng của Google Vids đến đúng số giây đã chọn và tạo một video duy nhất.
  - Với video **16–25 giây**, nhập kịch bản nối cảnh vào Prompt Extend 1. Với video **26–30 giây**, nhập thêm phần kết vào Prompt Extend 2.
  - Chọn tỉ lệ khung hình: **9:16 (Dọc TikTok/Reels/Shorts)** hoặc **16:9 (Ngang YouTube)**.
  - Chọn độ phân giải (720p hoặc 1080p) và tích chọn **Tự động xóa watermark Veo**.
- **Bước 4: Bắt đầu tạo video**
  - Bấm nút **Tạo video & tải xuống** để hệ thống dùng ngay các tài khoản đã kiểm tra và còn phù hợp.
  - Hoặc bấm **Thêm vào hàng đợi** để hệ thống chạy ngầm liên tục nhiều video.

---

## 2. QUẢN LÝ TÀI KHOẢN GOOGLE & TỰ ĐỘNG ĐĂNG NHẬP 2FA

### 2.1. Cơ chế Profile Chrome độc lập & Bảo mật DPAPI
- Mỗi tài khoản Google được lưu trong một thư mục Profile Chrome riêng biệt trong `%LOCALAPPDATA%`.
- Hoàn toàn **không ảnh hưởng** đến trình duyệt Chrome cá nhân hàng ngày của bạn.
- Mật khẩu và mã khóa 2FA TOTP được mã hóa bằng chuẩn **Windows DPAPI** trực tiếp trên phần cứng máy tính của bạn, không gửi đi bất kỳ máy chủ bên ngoài nào.

### 2.2. Thêm hàng loạt tài khoản (Bulk Add)
1. Tại tab **Tài khoản**, bấm nút **Thêm hàng loạt**.
2. Nhập danh sách tài khoản theo định dạng:
   ```text
   email1@gmail.com | matkhau1 | JBSWY3DPEHPK3PXP | recovery1@gmail.com
   email2@gmail.com:matkhau2:4S654S654S654S65:recovery2@gmail.com
   email3@gmail.com	matkhau3	JBSWY3DPEHPK3PXP	recovery3@gmail.com
   ```
   *(Hỗ trợ phân cách bằng dấu gạch đứng `|`, hai chấm `:`, tab hoặc dấu phẩy)*.
3. Bấm **Thêm & Tự động đăng nhập**.
4. Trình duyệt ngầm sẽ tự động:
   - Điền Email & Mật khẩu.
   - Tự động sinh mã 2FA 6 số thời gian thực từ khóa TOTP Secret Key và điền vào bước xác minh.
   - Kiểm tra gói Google Vids và lưu phiên đăng nhập vĩnh viễn.
5. Tài khoản trùng email sẽ không được thêm lần nữa. Mật khẩu, khóa 2FA và email khôi phục mới sẽ cập nhật vào kho mã hóa của tài khoản đã có; hệ thống chỉ tự đăng nhập lại khi phiên cũ đã hết hạn. Gmail có khác biệt chữ hoa/thường, dấu chấm, hậu tố `+tag` hoặc miền `googlemail.com` vẫn được nhận diện là cùng một tài khoản.

### 2.3. Xử lý khi Google yêu cầu xác minh bảo mật (Captcha/Điện thoại)
Nếu Google yêu cầu nhập Captcha hoặc bấm số trên điện thoại, bạn chỉ cần bấm nút **Mở Chrome** ở dòng tài khoản đó. Trình duyệt Chrome sẽ xuất hiện trên màn hình, bạn xác minh thủ công một lần rồi đóng cửa sổ lại.

### 2.4. Chọn và bật/tắt tài khoản hàng loạt
1. Mở tab **Tài khoản**, sau đó dùng menu **Chọn nhanh**.
2. Chọn nhóm cần xử lý: đang bật, đang tắt, sẵn sàng, đang chạy, cần đăng nhập, còn lượt hoặc hết lượt.
3. Bấm **Bật hàng loạt** hoặc **Tắt hàng loạt**. Bạn vẫn có thể tích chọn từng tài khoản thủ công.
4. Tài khoản đang chạy task, đang đăng nhập hoặc đang kiểm tra sẽ được bỏ qua để tránh gián đoạn tiến trình.

---

## 3. NGHỆ THUẬT VIẾT PROMPT & DÙNG ẢNH THAM CHIẾU (@IMAGE)

### 3.1. Cấu trúc Prompt chuẩn 4 phần
Một prompt điện ảnh chất lượng cao cần đủ 4 thành tố:
1. **Chủ thể (Subject):** Nhân vật, độ tuổi, trang phục, diện mạo hoặc vật thể chính.
2. **Hành động (Action):** Chuyển động nhẹ nhàng, bước đi, nụ cười, cử chỉ tay chân mượt mà.
3. **Bối cảnh & Ánh sáng (Setting & Lighting):** Địa điểm, thời gian trong ngày (hoàng hôn, đêm neon), ánh sáng vàng dịu (golden hour, soft cinematic light).
4. **Góc máy & Chất lượng (Camera & Style):** Cận cảnh (close-up), góc quay flycam (drone shot), 4k ultra-detailed, photorealistic, 24fps film grain.

### 3.2. Giữ đồng nhất nhân vật với `@Image1`, `@Image2`, `@Image3`
Khi tải ảnh lên khung Ảnh tham chiếu:
- Ảnh 1 được gán thẻ `@Image1`.
- Ảnh 2 được gán thẻ `@Image2`.
- Ảnh 3 được gán thẻ `@Image3`.

**Ví dụ Prompt:**
> *"Cận cảnh khuôn mặt nhân vật giống hệt **@Image1** đang mỉm cười tự tin nhìn vào ống kính, mái tóc khẽ bay trong gió nhẹ, phía sau là phố cổ Hà Nội mùa thu với những tia nắng vàng xuyên qua tán cây, cinematic lighting, photorealistic 8k."*

---

## 4. KỸ THUẬT NỐI CẢNH EXTEND MỞ RỘNG 20 GIÂY

Google Vids hiện hỗ trợ tạo trực tiếp tối đa 15 giây. Video 5–15 giây chỉ dùng một lượt Create. Video dài hơn được nối bằng một hoặc hai lượt Extend:
1. **Ô Prompt 0s - 10s:** Mô tả bối cảnh và hành động mở đầu.
2. **Prompt Extend 1:** Mô tả hành động tiếp diễn từ tư thế hoặc góc máy kết thúc của clip đầu.
3. **Prompt Extend 2 (26–30s):** Mô tả phần kết, tiếp tục từ đúng kết quả của Extend 1.
3. Hệ thống sẽ tự động:
   - Tạo đoạn 10 giây đầu tiên.
   - Bấm **Extend**, đưa prompt nối tiếp vào và render đoạn 2.
   - Chèn vào timeline và kích hoạt lệnh **Expand video to fill the scene**.
   - Xuất file video hoàn chỉnh đến 30 giây đồng nhất tỉ lệ và âm thanh.

---

## 5. TẠO VIDEO HÀNG LOẠT THEO CHIẾN DỊCH

Tab **Tạo video hàng loạt** dùng để chuẩn bị nhiều video trên cùng một màn hình theo dạng bảng.

1. Bấm **Tạo mới**, nhập tên chiến dịch và chọn thư mục gốc. Từ phiên bản 7.1.2, thư mục tổng chỉ mang **tên chiến dịch**, không có ngày (ví dụ `Chua_Jesus`). Mỗi task nằm trong một thư mục con theo dạng **`Tên chiến dịch_DD_MM_số thứ tự`**, đánh số từ 1 đến n (ví dụ `Chua_Jesus_03_12_1`, `Chua_Jesus_03_12_2`,...). Video và caption mang đúng tên thư mục task, ví dụ `Chua_Jesus_03_12_1.mp4` và `Chua_Jesus_03_12_1.txt`; ảnh tham chiếu nằm trong thư mục `images`.
2. Bấm **Thêm video** để tạo dòng mới. Mỗi dòng tương ứng với một video và có prompt, ảnh tham chiếu, tỷ lệ khung hình, độ phân giải, thời lượng cùng trạng thái riêng. Có thể chọn tối đa 3 ảnh JPG, PNG hoặc WEBP, mỗi ảnh không quá 10 MB. Khi thêm ảnh, ô này hiển thị **Đang thêm ảnh…** rồi cập nhật thumbnail mà không tải lại toàn bộ bảng.
3. Có thể dán một prompt dài gồm nhiều đoạn hoặc nhiều dòng trực tiếp vào ô prompt. Toàn bộ nội dung vẫn nằm trong dòng hiện tại và không tự sinh task mới.
   Khi dùng **Nhập nhiều prompt**, từ phiên bản 7.1.3 mọi dòng được tạo cũng dùng đúng mẫu `Tên chiến dịch_DD_MM_số thứ tự`, tiếp nối số thứ tự hiện có của chiến dịch.
4. Dùng phần **Cài đặt mặc định** để áp dụng nhanh tỷ lệ, độ phân giải, thời lượng, tùy chọn xóa watermark và thư mục xuất cho các video được chọn. Mục thời lượng có lựa chọn **Tùy chỉnh** để nhập số nguyên từ 5 đến 30 giây; từng dòng cũng có thể đặt một thời lượng tùy chỉnh riêng.
5. Bấm **Thêm vào hàng đợi** để lưu các video sẵn sàng vào hàng chờ, hoặc bấm **Tạo video** để chạy ngay.
6. Khi bắt đầu chạy, ứng dụng không chuyển sang tab **Hàng đợi**. Nút tạo đổi thành nút **Dừng** màu đỏ để thể hiện trạng thái đang xử lý.
7. Bấm **Dừng** nếu muốn hủy toàn bộ task đang chờ và đang chạy. Các tiến trình trình duyệt liên quan sẽ được đóng và chiến dịch được mở khóa để chỉnh sửa tiếp.
8. Khi chiến dịch có dòng **Lỗi** hoặc **Đã hủy**, bấm **Chạy lại task lỗi**. Nếu đang chọn các dòng lỗi, ứng dụng chỉ chạy lại những dòng đó; nếu không chọn, toàn bộ task lỗi của chiến dịch hiện tại được đưa xuống cuối hàng đợi. Các video đã hoàn thành không bị tạo lại.
9. Cụm nút cuối mỗi dòng cho phép điều khiển riêng: **Chạy** đưa một task vào hàng đợi hoặc chạy lại task lỗi; **Dừng** kết thúc task đang chạy nhưng giữ lại để chạy lại; **Hủy** gỡ task khỏi hàng đợi và mở khóa dòng để chỉnh sửa. Các thao tác này không ảnh hưởng những task khác.

Trong lúc xử lý, cột **Trạng thái** của mỗi dòng cập nhật trực tiếp từ hàng đợi, gồm bản nháp, đang chờ, đang tạo theo phần trăm, hoàn thành hoặc lỗi. Thanh bước phía trên hiển thị tiến độ trung bình của chiến dịch; bước **3. Kiểm tra & tạo** sáng khi đang chạy và chuyển dấu hoàn thành khi tất cả video đã xong.

Ảnh tham chiếu được sao chép vào đúng thư mục của dòng video trong chiến dịch. Khi thay ảnh, ứng dụng tự dọn ảnh và thumbnail cũ do ứng dụng quản lý; nếu quá trình nhập lỗi, các file chép dở cũng được xóa để không tích lũy dữ liệu rác.

Mỗi chiến dịch nên dùng một tên dễ nhận biết. Quy tắc đặt tên thư mục tổng mới áp dụng cho chiến dịch được tạo từ phiên bản 7.1.2; chiến dịch cũ giữ nguyên đường dẫn để không làm hỏng dữ liệu. Task mới thêm vào chiến dịch cũ vẫn dùng mẫu `Tên chiến dịch_DD_MM_số thứ tự`. Không tự ý di chuyển hoặc đổi tên các thư mục con khi chiến dịch đang chạy.

---

## 6. QUẢN LÝ HÀNG ĐỢI ĐA LUỒNG (QUEUE AUTOMATION)

- **Cơ chế tự phân tài khoản rảnh:** Khi bạn xếp hàng chục video vào tab **Hàng đợi**, hệ thống sẽ tự động tìm kiếm các tài khoản Google đang rảnh để chạy tác vụ.
- **Thứ tự FIFO:** Task vào hàng đợi trước được xét chạy trước. Khi một tài khoản hoàn thành và rảnh, hệ thống tự lấy task cũ nhất mà tài khoản đó có thể xử lý; task bấm **Chạy lại** được đưa xuống cuối hàng.
- **Tự duy trì liên tục:** Hệ thống kiểm tra lại hàng đợi mỗi 15 giây trong khi còn task chờ, nhờ đó tự nhận tài khoản vừa rảnh ngay cả khi một tín hiệu cập nhật bị bỏ lỡ.
- **Ghi nhớ khả năng thời lượng:** Nếu tài khoản không tạo được đúng số giây task yêu cầu, hệ thống thử lại đúng một lần trên cùng tài khoản. Nếu lần thứ hai vẫn không đáp ứng, ứng dụng ghi nhớ giới hạn có bằng chứng, chuyển task sang tài khoản phù hợp khác và không chọn lại tài khoản cũ cho task vượt khả năng. Tài khoản đó vẫn có thể chạy video ngắn hơn.
- **Không xung đột:** Mỗi tài khoản chạy trong môi trường trình duyệt tách biệt, đảm bảo tiến trình render độc lập.
- **Các thao tác quản lý:**
  - **Bắt đầu:** Khởi động task đang ở trạng thái chờ (waiting).
  - **Chạy lại (Retry):** Thử lại ngay tác vụ bị gián đoạn hoặc lỗi quota.
  - **Chỉnh sửa:** Cập nhật lại prompt, tên file hoặc cấu hình trước khi chạy.
  - **Xóa:** Hủy bỏ tác vụ khỏi danh sách.
- Khi kiểm tra hàng loạt, ngưỡng quota tối thiểu được lấy theo thời lượng video đang chọn. Nếu tài khoản trước đó bị tự tắt vì ngưỡng này nhưng quota còn đủ cho video mới, ứng dụng sẽ bật lại tài khoản đó khi thêm task; tài khoản bị bạn tắt thủ công không bị bật lại.

---

## 7. TỰ ĐỘNG XÓA WATERMARK AI

- Khi tích chọn **Tự động xóa watermark Veo**, ngay sau khi tải video từ Google Vids về máy:
- Engine Gemini Watermark Remover nhận diện và tái tạo vùng logo theo từng khung hình, giúp hạn chế nhòe và không cần cắt xén video.
- Nếu mẫu logo chưa được nhận diện, ứng dụng tự chuyển sang FFmpeg delogo để giữ tương thích với video Google Vids cũ.
- Tệp chỉ được thay thế sau khi ứng dụng xác nhận đầu ra giữ nguyên kích thước và thời lượng; âm thanh gốc được bảo toàn.

---

## 8. KHO VIDEO & QUẢN LÝ FILE ĐẦU RA

- Toàn bộ video thành phẩm được lưu trong thư mục cấu hình (mặc định là `Videos` của máy tính).
- Tên file được tự động đánh số thứ tự và sinh mã ngẫu nhiên duy nhất: `task-X-YYYYMMDD_random.mp4`.
- Tại tab **Kho video**, bạn có thể:
  - Xem thumbnail và thông số chi tiết (độ phân giải, thời lượng, ngày tạo).
  - Bấm **Mở file** để phát video bằng trình xem mặc định của Windows.
  - Bấm **Xem trong thư mục** để mở đúng thư mục chứa file trong Windows File Explorer.

---

## 9. GHÉP VIDEO CHIẾN DỊCH

Tab **Ghép video** tạo một video dài từ toàn bộ MP4 đã hoàn thành trong một chiến dịch:

1. Bấm **Mở chiến dịch** hoặc chọn một mục trong danh sách chiến dịch gần đây.
2. Ứng dụng quét các thư mục task và sắp theo số thứ tự thực `1, 2, 3, ..., 10`; video số 10 không bị xếp trước video số 2.
3. Kiểm tra số video sẵn sàng, tổng thời lượng và các dòng báo thiếu/lỗi.
4. Nếu chiến dịch chưa đủ video, quay lại tạo video còn thiếu hoặc bật **Bỏ qua video thiếu** để chủ động ghép các đoạn hiện có.
5. Nhập tên file đầu ra rồi bấm **Ghép video**. Có thể theo dõi phần trăm hoặc bấm **Dừng ghép**.
6. Khi hoàn tất, bấm **Mở video** hoặc **Mở thư mục**. File được lưu ngay trong thư mục gốc của chiến dịch.

Video khác kích thước hoặc FPS được chuẩn hóa theo tỷ lệ và độ phân giải mặc định của chiến dịch. Âm thanh gốc được giữ; đoạn không có âm thanh được chèn khoảng lặng để toàn bộ timeline không bị lệch.

---

## 10. NÚT CHUÔNG THÔNG BÁO & XỬ LÝ NHANH TASK LỖI

Nút hình **Chiếc chuông 🔔** ở góc trên bên phải thanh tiêu đề tích hợp trung tâm thông báo thời gian thực:
- **Chấm đỏ kèm số lượng**: Báo hiệu số lượng task gặp sự cố cần sửa (hoặc video đã tạo xong).
- Khi bấm vào chuông:
  - **Với task lỗi**: Hiển thị rõ nguyên nhân lỗi (quota, mạng, phiên...), cung cấp nút **"🔄 Chạy lại"** ngay lập tức và nút **"✏️ Sửa kịch bản"** để đưa thẳng bạn vào màn hình chỉnh sửa thông số.
  - **Với task hoàn thành**: Cung cấp nút xem video trực tiếp hoặc mở thư mục chứa file.
  - Có nút **"Chạy lại tất cả lỗi"** giúp bạn chạy lại toàn bộ hàng loạt chỉ với 1 cú click.

---

## 11. CÂU HỎI THƯỜNG GẶP & XỬ LÝ SỰ CỐ (FAQ)

### ❓ Google báo lỗi "Generating video failed" hoặc quota tạm thời đạt giới hạn?
Google Vids áp dụng định mức quota theo giờ hoặc theo ngày cho từng tài khoản. Bạn chỉ cần bấm **Chạy lại (Retry)** sau 10 - 20 phút, hoặc thêm nhiều tài khoản Google vào tab Tài khoản để hệ thống tự động luân phiên.

### ❓ Tại sao tài khoản có trạng thái "NOT_LOGGED_IN"?
Nghĩa là tài khoản chưa được đăng nhập trên profile riêng của ứng dụng. Bạn chỉ cần bấm nút **"Mở Chrome"** ở dòng tài khoản đó, đăng nhập Google một lần rồi đóng cửa sổ lại.

### ❓ Video tải về lưu ở đâu?
Video được lưu tại đường dẫn hiển thị ở ô **Thư mục lưu video** tại tab Tạo video. Bạn có thể thay đổi đường dẫn này bằng nút chọn thư mục bất kỳ lúc nào.

### ❓ Làm sao biết ứng dụng đã có phiên bản mới?
Bạn có thể bấm **Kiểm tra phiên bản** bên dưới thông tin phiên bản ở cuối sidebar để chủ động kiểm tra ngay. Trong lúc kiểm tra, nút hiển thị trạng thái xử lý; sau đó ứng dụng sẽ báo đang dùng bản mới nhất, đã tìm thấy bản mới hoặc chưa thể kết nối máy chủ.

Nếu không bấm nút, ứng dụng vẫn tự kiểm tra kho phát hành chính thức khi khởi động, mỗi 5 phút trong tiến trình nền, khi bạn quay lại cửa sổ và khi mạng kết nối lại. Nếu có bản mới, popup tiếng Việt sẽ xuất hiện ngay trong phiên đang chạy mà không cần tải lại hoặc tắt mở phần mềm.

Mọi phiên bản mới đều là cập nhật bắt buộc. Popup cập nhật khóa giao diện, không có nút đóng hoặc **Để sau**. Từ phiên bản 3.0.1, bấm **Tải & cập nhật ngay** để tải bộ cài trong nền mà không mở trình duyệt. Thanh tiến độ hiển thị phần trăm, dung lượng và tốc độ tải. Sau khi ứng dụng xác minh SHA-256 thành công, bấm **Đóng bản cũ & mở bản mới** để cài đặt im lặng và tự khởi động phiên bản mới.

### ❓ Nút Donate dùng để làm gì?
Nút **Donate** trên thanh tiêu đề mở popup chứa mã QR và thông tin chuyển khoản để bạn có thể tự nguyện ủng hộ quá trình phát triển HT Studio. Ngoài ra, một meme robot cà phê nhỏ sẽ xuất hiện ngẫu nhiên mỗi 10–20 phút trong khoảng trống sidebar; bấm vào meme để xem mã QR và lời cảm ơn, hoặc bấm `×` để đóng. Việc ủng hộ không bắt buộc và không ảnh hưởng đến chức năng hoặc quyền lợi của key bản quyền đã kích hoạt.

### ❓ Máy khác chạy lỗi thì cần làm gì?

1. Bấm **Kiểm tra hệ thống** ở cuối sidebar.
2. Xử lý các mục màu đỏ như thiếu Chrome/Edge, thiếu công cụ video, không có quyền ghi hoặc ổ đĩa còn dưới 1 GB.
3. Cập nhật Chrome/Edge nếu ứng dụng báo trình duyệt quá cũ.
4. Đăng nhập lại từng tài khoản Google trên chính máy đang sử dụng; không sao chép profile hay tệp credential từ máy khác.
5. Nếu lỗi vẫn còn, bấm **Xuất chẩn đoán** và gửi tệp ZIP cho bộ phận hỗ trợ. ZIP không chứa mật khẩu, cookie, token, prompt, ảnh hoặc video.

Thư mục xuất mặc định trên mỗi máy là `Downloads\HT Vids Studio`. Ứng dụng sẽ kiểm tra quyền ghi trước khi nhận task.

### ❓ Làm sao để gửi lỗi cho tác giả xử lý nhanh nhất?
Bạn hãy bấm **Hỗ trợ → Gửi phiếu cho Admin**, nhập tiêu đề và nội dung, thêm ảnh hoặc bấm **Chụp cửa sổ ứng dụng**. Có thể bật tùy chọn gửi nhật ký hoạt động đã làm sạch. Nội dung, hình ảnh và tệp nhật ký được gửi trực tiếp tới Telegram của Admin, không lưu trong Google Sheets.

---

## 12. GỬI PHIẾU HỖ TRỢ QUA TELEGRAM

1. Bấm **Hỗ trợ** ở cuối sidebar rồi chọn **Gửi phiếu cho Admin**.
2. Chọn loại lỗi và mức độ, nhập tiêu đề cùng mô tả chi tiết.
3. Thêm tối đa 3 ảnh PNG/JPG/WEBP hoặc bấm **Chụp cửa sổ ứng dụng**.
4. Kiểm tra tùy chọn nhật ký chẩn đoán rồi bấm **Gửi cho admin**.
5. Ứng dụng gửi tin nhắn, hình ảnh và tệp nhật ký trực tiếp qua Telegram Bot API.
6. Danh sách bên phải là lịch sử gửi được lưu cục bộ trên máy; Admin tiếp nhận và xử lý phiếu trong Telegram.

Nhật ký gửi đi không chứa mật khẩu, cookie, khóa 2FA, token, prompt, ảnh tham chiếu hoặc video. Chỉ gửi phiếu hỗ trợ khi người dùng chủ động xác nhận trong ứng dụng.

---

## 13. KÊNH KẾT NỐI & HỖ TRỢ KỸ THUẬT TRỰC TIẾP

Khi cần giải đáp thắc mắc, yêu cầu nâng cấp tính năng hoặc hỗ trợ kỹ thuật, bạn có thể kết nối trực tiếp với tác giả qua hai kênh chính thức:

- 📱 **Zalo:** Quét mã QR tại mục **Hỗ trợ** (Tài khoản: **Hiếu đây rồi**).
- ✈️ **Telegram:** **[@NLTH_MEDIA](https://t.me/NLTH_MEDIA)** (Hỗ trợ 24/7).

*(Chỉ cần bấm nút **Hỗ trợ** ở góc trái dưới cùng ứng dụng để hiển thị mã QR quét bằng điện thoại).*

---

## 14. API

API cho phép Video Factory hoặc hệ thống khác gửi task vào cùng hàng đợi đang dùng trong HT Vids Studio và tải video MP4 hoàn chỉnh về.

### Bật API và tạo token

1. Mở HT Vids Studio, bấm **API điều khiển** ở cuối thanh bên.
2. Bấm **Tạo token mới**. Sao chép token ngay; token chỉ hiện một lần và được lưu bằng Windows DPAPI.
3. Chọn cổng (mặc định `8790`).
4. Chọn **Chỉ 127.0.0.1** nếu dùng Cloudflare Tunnel chạy trên cùng máy, hoặc **Cả mạng LAN** nếu Video Factory kết nối trực tiếp trong LAN.
5. Bật **Máy chủ API** rồi bấm **Lưu & áp dụng**.

Mọi request phải có `Authorization: Bearer <token>`. Ví dụ dưới đây dùng PowerShell/Linux shell với biến `TOKEN` và địa chỉ mặc định:

```bash
BASE=http://127.0.0.1:8790/api/v1
TOKEN='token-vừa-tạo'
```

Không mở trực tiếp cổng 8790 ra Internet. Khi cần truy cập ngoài LAN, nên dùng Cloudflare Tunnel có chính sách truy cập phù hợp. Máy Windows phải luôn bật và HT Vids Studio phải đang chạy.

### Kiểm tra trạng thái

```bash
curl -H "Authorization: Bearer $TOKEN" "$BASE/health"
```

### Danh sách tài khoản

Email (nếu có) được che bớt; API không bao giờ trả mật khẩu, cookie hoặc khóa 2FA.

```bash
curl -H "Authorization: Bearer $TOKEN" "$BASE/accounts"
```

### Tạo task

`prompt` và `client_ref` là bắt buộc. Khi gửi lại do lỗi mạng hoặc hết thời gian chờ, giữ nguyên `client_ref` của yêu cầu ban đầu. API trả cùng `task_id` và trạng thái hiện tại của task. Dùng `client_ref` mới cho mỗi video mới.

Với yêu cầu chỉ có văn bản, gửi `Content-Type: application/json`.

```bash
curl -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
  --data-binary '{"prompt":"Cảnh mở đầu của video","extend_prompt_1":"Cảnh nối tiếp","duration":20,"client_ref":"factory-001"}' \
  "$BASE/tasks"
```

Khi gửi kèm ảnh, dùng `multipart/form-data`. `--form-string` giữ nguyên văn bản, kể cả prompt bắt đầu bằng `@Image1`.

```bash
curl -X POST -H "Authorization: Bearer $TOKEN" \
  --form-string 'prompt=@Image1 xuất hiện trong cảnh mở đầu' \
  --form-string 'extend_prompt_1=Cảnh nối tiếp' \
  -F 'duration=20' \
  -F 'aspect=9:16' \
  -F 'resolution=720p' \
  -F 'remove_watermark=true' \
  -F 'client_ref=factory-002' \
  -F 'images=@a.jpg' \
  "$BASE/tasks"
```

Có thể gửi tối đa 3 ảnh JPG/PNG/WEBP, mỗi ảnh tối đa 10 MB. Thứ tự file `images` tương ứng `@Image1`, `@Image2`, `@Image3`. Thêm `account=acc_...` để khóa vào một tài khoản, hoặc bỏ trống để app tự phân phối. Thêm `callback_url=https://...` nếu muốn nhận webhook.

Từ bản 7.1.7, HT Vids Studio xác nhận từng ảnh trong Google Vids rồi mới nhập prompt. Ứng dụng kiểm tra lại nội dung prompt trước khi bấm **Tạo**.

### Xem một task

```bash
TASK_ID='t_...'
curl -H "Authorization: Bearer $TOKEN" "$BASE/tasks/$TASK_ID"
```

### Lọc danh sách task

```bash
curl -H "Authorization: Bearer $TOKEN" \
  "$BASE/tasks?status=done&since=2026-12-01T00:00:00Z&client_ref=factory-001"
```

Danh sách sắp xếp mới nhất trước và trả tối đa 200 task.

### Tải video

```bash
curl -H "Authorization: Bearer $TOKEN" -o out.mp4 \
  "$BASE/tasks/$TASK_ID/video"
```

Endpoint trả `404` cho tới khi task hoàn tất. Nếu task bật xóa watermark, đây là bản MP4 đã xử lý watermark.

### Hủy task

```bash
curl -X POST -H "Authorization: Bearer $TOKEN" \
  "$BASE/tasks/$TASK_ID/cancel"
```

### Chạy lại task lỗi hoặc đã hủy

```bash
curl -X POST -H "Authorization: Bearer $TOKEN" \
  -H 'Idempotency-Key: factory-001:retry-1' \
  "$BASE/tasks/$TASK_ID/retry"
```

Task chạy lại được đưa xuống cuối hàng đợi. Khi gửi lại cùng một lệnh `/retry` vì lỗi mạng, giữ nguyên `Idempotency-Key` để API trả trạng thái hiện tại, kể cả khi lượt chạy đã kết thúc. Dùng khóa mới khi chủ động yêu cầu một lượt khác. Gọi `/retry` khi task đang chờ hoặc đang chạy sẽ trả trạng thái hiện tại.

Mỗi lượt chạy có tối đa một lần tự thử thêm nếu lỗi xảy ra trước khi bấm Tạo và còn tài khoản phù hợp. Lỗi nhập prompt hoặc lỗi sau khi đã bấm Tạo chuyển task sang `failed`. Task API đã hủy vẫn giữ `client_ref`, để Video Factory gửi lại cùng mã sẽ nhận trạng thái `canceled`.

### Callback

Khi task có `callback_url` và chuyển sang `done`, `failed` hoặc `canceled`, app POST nội dung giống `GET /tasks/{task_id}`. Header `X-HT-Signature` là HMAC-SHA256 của chính chuỗi JSON body với token làm khóa. App thử tối đa 3 lần; bên gửi vẫn nên hỏi trạng thái định kỳ để dự phòng.

### Lưu trữ và mã lỗi

Video API được lưu tại `Downloads\HT Vids Studio\api\<task_id>\video.mp4` và không bị dọn trước 7 ngày. App nhận tối đa 200 task đang chờ.

Các `error.code` ổn định: `INVALID_INPUT`, `NO_ACCOUNT_AVAILABLE`, `NOT_LOGGED_IN`, `QUOTA_EXCEEDED`, `DURATION_UNSUPPORTED`, `GENERATION_FAILED`, `DOWNLOAD_FAILED`, `WATERMARK_FAILED`, `TIMEOUT`, `CANCELED`, `INTERNAL`.
