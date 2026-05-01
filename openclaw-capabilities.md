# OpenClaw Capabilities

OpenClaw là một nền tảng agent AI và gateway CLI, cho phép bạn triển khai và quản lý trợ lý AI cục bộ.

## 1. Điều OpenClaw có thể làm

- Chạy agent AI cá nhân trên máy bạn
- Quản lý gateway WebSocket để agent và kênh giao tiếp liên kết
- Kết nối với nhiều provider AI như OpenAI, Anthropic, và các mô hình khác
- Tạo workflow tự động qua agent, session và cron job
- Cấu hình môi trường và xác thực truy cập (token, password)
- Quản lý skills/plugin để agent truy cập web, file, terminal, email, v.v.
- Chạy dưới dạng daemon/service trên Windows
- Quản lý phiên trò chuyện và bộ nhớ session
- Audit bảo mật và kiểm tra thiết lập

## 2. Chức năng chính

### 2.1 Gateway và agent

- `openclaw gateway status` — kiểm tra trạng thái gateway
- `openclaw agent` — chạy agent turn qua gateway hoặc local
- `openclaw agents list` — liệt kê agent đã cấu hình

### 2.2 Onboarding và cấu hình

- `openclaw onboard` — thiết lập gateway, workspace và skills
- `openclaw configure` — cấu hình API key, kênh chat, gateway
- `openclaw config` — sửa config không tương tác

### 2.3 Tích hợp công cụ

- Thêm plugin/kênh chat như Telegram, WhatsApp, Discord, Slack
- Sử dụng `openclaw channels` để quản lý kết nối chat
- Dùng `openclaw webhooks` để xử lý webhook
- Dùng `openclaw memory` để quản lý bộ nhớ agent

### 2.4 Hỗ trợ dev và vận hành

- `openclaw doctor` — kiểm tra sức khỏe hệ thống
- `openclaw logs` — xem log gateway
- `openclaw security audit --deep` — audit bảo mật
- `openclaw reset` — reset local config/state

## 3. Dự án phù hợp với OpenClaw

- Trợ lý support ticket tự động
- Trợ lý lập trình nội bộ
- Bot tổng hợp log và giám sát sự kiện
- Agent truy vấn tài liệu nội bộ và web search
- Hệ thống tự động hóa workflow email và task

## 4. Ưu điểm

- Chạy cục bộ, kiểm soát dữ liệu tốt hơn
- Hỗ trợ nhiều provider AI và cấu hình linh hoạt
- Có gateway cho nhiều kênh và agent
- Dễ cài đặt bằng npm và tương thích Windows/WSL2

## 5. Hạn chế cần lưu ý

- OpenClaw còn beta, có thể có lỗi và giới hạn
- Windows native có thể gặp hạn chế; WSL2 là tùy chọn tốt hơn
- Cần cấu hình API key nếu chạy local với các provider
- Cần chú ý bảo mật khi mở gateway và chia sẻ token

---

*File này giúp bạn hiểu nhanh OpenClaw có thể làm gì và phù hợp với những loại dự án nào.*
