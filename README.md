# Court Armor

Ứng dụng ghi nhật ký tập luyện cầu lông, chạy trực tiếp trên trình duyệt và có thể cài lên màn hình chính điện thoại.

## Sử dụng

- Mở `index.html` để xem ứng dụng trên máy tính.
- Trên điện thoại, ứng dụng tự mở buổi tập của đúng ngày hiện tại; lịch của các ngày khác và hiệu ứng nền được ẩn để giao diện nhẹ, dễ thao tác.
- Dữ liệu bài tập được lưu trên thiết bị đang sử dụng. Dùng chức năng **Xuất JSON** để sao lưu thủ công, hoặc tạo mã tài khoản trong phần **Cài đặt** để lưu/khôi phục dữ liệu qua cloud trên thiết bị khác.
- Mã tài khoản là bí mật dùng để truy cập dữ liệu: ai có mã đều có thể đọc và ghi đè bản sao lưu. Hãy giữ mã riêng tư; trên thiết bị mới, khôi phục dữ liệu bằng mã trước khi tiếp tục chỉnh sửa. Nếu chỉnh sửa đồng thời trên nhiều thiết bị, bản lưu sau cùng sẽ ghi đè bản trước.
- Sau khi mở ứng dụng lần đầu từ một địa chỉ HTTPS, ứng dụng có thể tải lại ngoại tuyến. Trên Android, chọn **Cài đặt ứng dụng** trong trình duyệt; trên iPhone, chọn **Thêm vào Màn hình chính** trong Safari.

## Thiết lập sao lưu cloud

Backend dùng Supabase RPC với mã tài khoản ngẫu nhiên 128-bit. Chỉ mã băm SHA-256 được lưu trong bảng `workout_backups`; RLS được bật, client không có quyền đọc trực tiếp bảng và không chứa secret/service-role key.

Để dựng lại backend, chạy nội dung [`supabase/schema.sql`](./supabase/schema.sql) một lần trong SQL Editor của dự án Supabase. Publishable key trong `index.html` chỉ có quyền gọi các RPC công khai đã giới hạn; không thay bằng secret key.

## GitHub Pages

Workflow trong `.github/workflows/deploy.yml` tự động triển khai trang web lên GitHub Pages khi có thay đổi trên nhánh `main`. Đường dẫn ứng dụng có dạng `https://<tên-tài-khoản>.github.io/<tên-repository>/`.
