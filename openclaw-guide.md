# OpenClaw Guide

## 1. Giới thiệu

OpenClaw là một CLI cho phép bạn chạy agent AI cá nhân, thiết lập gateway, quản lý session và kết nối dịch vụ AI. OpenClaw hoạt động tốt nhất trên WSL2 trên Windows, nhưng cũng có thể dùng native Windows với một số giới hạn.

> Tài liệu này tập trung vào cách cài đặt, cấu hình, khởi chạy và dùng OpenClaw trên máy Windows.

---

## 2. Cài đặt cơ bản

### 2.1 Yêu cầu

- Node.js (tốt nhất 18+ hoặc 20+)
- npm
- Windows: nên có WSL2 để tối ưu nhất

### 2.2 Cài OpenClaw bằng npm

```powershell
npm install -g openclaw@latest
```

### 2.3 Kiểm tra cài đặt

```powershell
openclaw --version
```

---

## 3. Onboarding và cài daemon

### 3.1 Onboarding nhanh

Chạy:

```powershell
openclaw onboard --install-daemon --non-interactive --accept-risk --flow quickstart --skip-ui
```

Lệnh trên sẽ:

- cài gateway service
- tạo workspace mặc định
- tạo cấu hình cơ bản
- tạo shortcut khởi động Windows

### 3.2 Nếu cần tương tác

```powershell
openclaw onboard --install-daemon
```

Nó sẽ hỏi bạn xác nhận rủi ro và tùy chọn flow. Nếu bạn chạy Windows native, OpenClaw sẽ hiển thị khuyến nghị dùng WSL2.

---

## 4. Kiểm tra trạng thái

### 4.1 Gateway status

```powershell
openclaw gateway status
```

Kết quả thường cho biết gateway đang chạy hay không, cổng và trạng thái dịch vụ.

### 4.2 Danh sách agents

```powershell
openclaw agents list
```

### 4.3 Kiểm tra workflow và session

```powershell
openclaw sessions list
openclaw agents inspect main
```

---

## 5. Cấu hình

### 5.1 Cấu hình web search

```powershell
openclaw configure --section web
```

Lệnh trên cho phép lưu API key cho các công cụ web search và plugin.

### 5.2 Cấu hình gateway auth

```powershell
openclaw configure --section gateway
```

Bạn có thể cấu hình:

- `gateway.auth` = `token` hoặc `password`
- `gateway.port`
- `gateway.bind`
- `gateway.token`

### 5.3 Cấu hình AI provider

OpenClaw hỗ trợ nhiều provider và API key khác nhau. Ví dụ:

```powershell
openclaw onboard --openai-api-key <key>
```

Hoặc cấu hình riêng với:

```powershell
openclaw configure --section ai
```

---

## 6. Các lệnh thường dùng

- `openclaw --version`
- `openclaw onboarding` / `openclaw onboard`
- `openclaw gateway status`
- `openclaw agents list`
- `openclaw configure --section web`
- `openclaw security audit --deep`
- `openclaw security audit --fix`
- `openclaw gateway logs`

---

## 7. Onboarding không tương tác

Khi cần chạy script hoặc tự động hóa, dùng:

```powershell
openclaw onboard --non-interactive --accept-risk --flow quickstart --install-daemon --skip-ui
```

Nếu bạn cần bỏ cài daemon:

```powershell
openclaw onboard --no-install-daemon
```

---

## 8. Windows và WSL2

OpenClaw khuyến nghị dùng WSL2 để tránh một số hạn chế native Windows. Nếu muốn, bạn có thể cài WSL2 bằng:

```powershell
wsl --install
```

Và sau đó chạy OpenClaw trong môi trường WSL nếu cần.

---

## 9. Bảo mật

- OpenClaw là dự án beta, nên dùng trong môi trường tin cậy.
- Nếu dùng gateway cho nhiều người, hãy cấu hình `token` hoặc `password` để bảo vệ truy cập.
- Chạy:

```powershell
openclaw security audit --deep
```

- Cân nhắc dùng `openclaw configure --section web` để lưu API key an toàn.

---

## 10. Khắc phục sự cố

### 10.1 OpenClaw không tìm thấy lệnh

- Kiểm tra cài đặt npm global và PATH.
- Nếu `openclaw --version` không chạy, thử cài lại:

```powershell
npm uninstall -g openclaw
npm install -g openclaw@latest
```

### 10.2 Onboarding dừng ở prompt

- Dùng `--non-interactive --accept-risk` để chạy tự động.
- Nếu cần chọn mode, dùng cờ `--flow quickstart`.

### 10.3 Gateway không chạy

- Kiểm tra Windows startup item và service file:
  - `C:\Users\User\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\OpenClaw Gateway.cmd`
  - `C:\Users\User\.openclaw\gateway.cmd`
- Khởi động lại terminal và chạy lại lệnh status.

---

## 11. Gợi ý sử dụng nhanh

- `openclaw gateway status` — kiểm tra gateway
- `openclaw agents list` — xem agent hiện có
- `openclaw onboard --install-daemon` — cài daemon
- `openclaw configure --section web` — cấu hình tìm kiếm web
- `openclaw security audit --fix` — cố gắng sửa cấu hình bảo mật

---

## 12. Dự án mẫu: Agent tự động trả lời support ticket

### 12.1 Ý tưởng

Tạo agent OpenClaw để:

- đọc file ticket / email từ thư mục dữ liệu
- phân tích nội dung câu hỏi và mức độ ưu tiên
- tạo câu trả lời dưới dạng Markdown
- lưu kết quả thành file hoặc gửi vào kênh nội bộ

### 12.2 Flow cơ bản

1. Chuẩn bị dữ liệu ticket
   - Đặt file ticket vào thư mục như `C:\Users\User\Documents\support-tickets`
   - Mỗi ticket có thể là file `.txt`, `.md`, `.json` hoặc `.eml`
2. Cấu hình AI provider
   - Dùng OpenAI, Anthropic, hoặc provider khác
   - Thêm API key bằng `openclaw configure --section ai`
3. Tạo agent để truy cập file
   - Đảm bảo OpenClaw có quyền đọc thư mục ticket và ghi file kết quả
4. Viết prompt xử lý ticket
   - Prompt nên gồm:
     - tóm tắt nội dung ticket
     - phân loại mức độ ưu tiên (cao/trung bình/thấp)
     - gợi ý hành động trả lời
     - xuất ra Markdown

### 12.3 Ví dụ cấu hình non-interactive

```powershell
openclaw onboard --non-interactive --accept-risk --flow quickstart --install-daemon --skip-ui
```

### 12.4 Ví dụ file ticket

File `ticket-001.md`:

```markdown
Subject: Lỗi đăng nhập tài khoản

Mô tả:
Khi tôi nhập mật khẩu và nhấn đăng nhập, hệ thống báo lỗi "Token không hợp lệ".

Môi trường:
- Windows 11
- Chrome 121
```

### 12.5 Ví dụ prompt cho agent

```text
Bạn là trợ lý support. Hãy đọc ticket dưới đây, phân loại mức độ ưu tiên, và viết phản hồi trả lời khách hàng.

Yêu cầu:
- Tóm tắt vấn đề ngắn gọn.
- Xác định mức độ ưu tiên: Cao/Trung Bình/Thấp.
- Kiểm tra nếu cần thêm thông tin từ khách hàng.
- Viết phản hồi bằng Markdown.

Ticket:
{{ticket_content}}
```

### 12.6 Lệnh đọc ticket và tạo trả lời

Nếu OpenClaw hỗ trợ truy cập file qua agent, bạn có thể dùng một workflow dạng script hoặc plugin:

```powershell
openclaw run --agent support-bot --prompt-file ticket-prompt.txt --input-file C:\Users\User\Documents\support-tickets\ticket-001.md
```

Hoặc nếu OpenClaw có command cụ thể để chạy agent:

```powershell
openclaw agent run support-bot --input-file C:\Users\User\Documents\support-tickets\ticket-001.md
```
```

### 12.7 Xuất kết quả Markdown

Lưu phản hồi vào file:

```powershell
openclaw agent run support-bot --input-file C:\Users\User\Documents\support-tickets\ticket-001.md > C:\Users\User\Documents\support-replies\reply-001.md
```

### 12.8 Mở rộng chức năng

- Tự động phân loại ticket bằng tags
- Dò lỗi và thêm bước kiểm tra thông tin
- Gửi kết quả vào Slack/Teams/email nếu OpenClaw có plugin tương ứng
- Kết hợp với `web search` để tra cứu nhanh tài liệu nội bộ

### 12.9 Lưu ý

- Kiểm tra bảo mật với `openclaw security audit --deep`
- Tránh để API key lộ trong file public
- Chỉ chạy OpenClaw trên dữ liệu ticket tin cậy

---

## 13. Tham khảo thêm

- OpenClaw docs: https://docs.openclaw.ai/install
- Hướng dẫn Windows: https://docs.openclaw.ai/windows

---

*File này được tạo để giúp bạn bắt đầu và sử dụng OpenClaw toàn diện trên Windows.*
