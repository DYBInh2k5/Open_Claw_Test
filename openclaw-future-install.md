# OpenClaw Future Download & Usage Guide

## 1. Tải OpenClaw ở đâu

OpenClaw không có package chính thức trên Windows store, nhưng bạn có cài đặt bằng npm từ npm registry.

### 1.1 Link tài liệu chính thức

- Trang cài đặt OpenClaw: https://docs.openclaw.ai/install
- Trang hướng dẫn Windows: https://docs.openclaw.ai/windows

### 1.2 Cài đặt bằng npm

Nếu bạn đã cài Node.js và npm, dùng lệnh:

```powershell
npm install -g openclaw@latest
```

Nếu muốn kiểm tra phiên bản:

```powershell
openclaw --version
```

---

## 2. Các bước dùng OpenClaw lần đầu

### 2.1 Onboarding & cài daemon

Chạy lệnh này để thiết lập nhanh và cài dịch vụ gateway:

```powershell
openclaw onboard --install-daemon --non-interactive --accept-risk --flow quickstart --skip-ui
```

### 2.2 Kiểm tra trạng thái

- Kiểm tra gateway:

```powershell
openclaw gateway status
```

- Kiểm tra agent:

```powershell
openclaw agents list
```

---

## 3. Nếu chỉ muốn dùng CLI tạm thời

Bạn có thể chạy agent local mà không cài daemon nếu chỉ cần test nhanh:

```powershell
openclaw agent --local -m "Hello" --model openai/gpt-5.5
```

> Lưu ý: bạn cần API key của provider tương ứng nếu chạy local.

---

## 4. Gỡ bỏ khi không dùng nữa

Nếu muốn gỡ OpenClaw hoàn toàn:

```powershell
openclaw uninstall --all --non-interactive --yes
npm uninstall -g openclaw
```

---

## 5. Lưu ý quan trọng

- OpenClaw là dự án beta; nên dùng trong môi trường tin cậy.
- Trên Windows, OpenClaw hoạt động tốt nhất với WSL2.
- Nếu bạn cần cài lại, chỉ cần xóa cài đặt cũ và chạy lại `npm install -g openclaw@latest`.

---

## 6. Tóm tắt nhanh

1. Cài Node.js + npm
2. `npm install -g openclaw@latest`
3. `openclaw onboard --install-daemon --non-interactive --accept-risk --flow quickstart --skip-ui`
4. `openclaw gateway status`
5. Nếu không dùng nữa: `openclaw uninstall --all --non-interactive --yes`
