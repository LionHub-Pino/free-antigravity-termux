# Free Antigravity CLI — Termux / Ubuntu

Nguồn: [Vahap Ogut và các cộng tác viên](https://github.com/vahapogut/free-antigravity-cli). Giữ nguyên lịch sử nguồn và giấy phép Apache-2.0; xem LICENSE và NOTICE.

Trong Ubuntu, cài Node.js/npm và native AGY theo README upstream, rồi build wrapper:

```bash
npm ci --ignore-scripts
npm run build
npm link
free-antigravity configure
free-antigravity
```

Từ Termux, sau khi đã cài bên trong Ubuntu PRoot:

```bash
bash termux/run-agy.sh
bash termux/run-agy.sh models
```

Khi native AGY đã chuyển endpoint sang proxy theo cơ chế upstream, cần mở qua wrapper để proxy chạy cùng. Chạy native một mình có thể khiến danh sách model trống.

API key và model cá nhân được cấu hình bằng `free-antigravity configure`. Kho này không kèm cấu hình tài khoản, khóa API, binary native hay bản sao lưu trên máy. Các provider OpenAI-compatible dùng endpoint và thông tin đăng nhập của chính người dùng.

Bản nền tại commit e020bc6ab680b45c1e32f81f737b4a66b272fd2f đã build và qua 255 test / 13 suite với `npm test -- --runInBand --testTimeout=30000` trong lần cài ngày 2026-12-30. Native AGY 1.6.2 đã liệt kê model qua wrapper trên thiết bị thử; upstream vẫn lưu ý bản tương thích được báo cáo trước đó là 1.5.6. Khả năng trả lời và hạn mức phụ thuộc nhà cung cấp API.
