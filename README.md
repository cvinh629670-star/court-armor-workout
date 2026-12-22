# Court Armor

Ứng dụng ghi nhật ký tập luyện cầu lông, chạy trực tiếp trên trình duyệt và có thể cài lên màn hình chính điện thoại.

## Sử dụng

- Mở `index.html` để xem ứng dụng trên máy tính.
- Trên điện thoại, ứng dụng tự mở buổi tập của đúng ngày hiện tại; lịch của các ngày khác và hiệu ứng nền được ẩn để giao diện nhẹ, dễ thao tác.
- Dữ liệu bài tập được lưu trên thiết bị đang sử dụng. Dùng chức năng **Sao lưu** trên máy tính để xuất dữ liệu khi cần chuyển thiết bị.
- Sau khi mở ứng dụng lần đầu từ một địa chỉ HTTPS, ứng dụng có thể tải lại ngoại tuyến. Trên Android, chọn **Cài đặt ứng dụng** trong trình duyệt; trên iPhone, chọn **Thêm vào Màn hình chính** trong Safari.

## GitHub Pages

Workflow trong `.github/workflows/deploy.yml` tự động triển khai trang web lên GitHub Pages khi có thay đổi trên nhánh `main`. Đường dẫn ứng dụng có dạng `https://<tên-tài-khoản>.github.io/<tên-repository>/`.
