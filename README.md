# Ôn từ vựng IELTS (3.5 → 6.5)

Web app ôn từ vựng theo kiểu lặp lại ngắt quãng (giống Anki): 5.000 từ: 830 từ của cuốn sách *IELTS 3.5 → 6.5 trong 12 tháng* và 4.170 từ mở rộng (B1–C1, AWL, cụm từ, thành ngữ), chia thành 200 ngày, mỗi ngày 25 từ.

Đây là một trang tĩnh thuần HTML/CSS/JS, không có bước build và không cần cài thư viện.

## Cấu trúc

| File | Nội dung |
|---|---|
| `index.html` | Toàn bộ giao diện và logic (lịch ôn SM-2 rút gọn, lộ trình 56 ngày, tiến độ, popup flashcard) |
| `words.json` | 830 từ: nghĩa, phiên âm, cụm từ đi kèm, câu ví dụ có dịch |
| `extra.json` | 4.170 từ mở rộng, 9 gói (cùng định dạng với `words.json`) |
| `stories.json` | Truyện ngắn dùng các từ của từng ngày |
| `render.yaml` | Cấu hình Static Site cho Render |

## Chạy trên máy

`index.html` tải dữ liệu bằng `fetch`, nên phải mở qua một web server, không mở trực tiếp file được:

```bash
python3 -m http.server 8000
# mở http://localhost:8000
```

## Deploy lên Render

1. Đẩy thư mục này lên một repo GitHub.
2. Trên Render chọn **New → Static Site**, rồi chọn repo đó.
3. Để trống *Build Command* và đặt *Publish Directory* là `.`.
4. Bấm **Create Static Site**.

(Cách khác: **New → Blueprint** và chọn repo. Render sẽ tự đọc `render.yaml`.)

Từ đó, mỗi lần `git push` lên nhánh chính, Render sẽ tự deploy lại.

## Lưu tiến độ

Bên ngoài claude.ai, tiến độ được lưu trong `localStorage` của từng trình duyệt (key `ielts-vocab-v1`). Muốn chuyển sang máy khác, dùng **Cài đặt → Sao lưu** để chép dữ liệu, rồi **Khôi phục** ở máy mới.

## Chạy bằng Docker (Render Web Service)

Repo có kèm `Dockerfile` (nginx). Có thể dùng nó để thay nội dung của một Web Service Docker có sẵn trên Render:

```bash
docker build -t ielts-vocab .
docker run -p 8080:10000 ielts-vocab   # mở http://localhost:8080
```
