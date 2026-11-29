# Trang đăng ký — Tiệm Xôi Mềm

**Trang đang chạy: https://thuannvo.github.io/tiem-xoi-mem/**

Trang tĩnh, không cần server. Dữ liệu đăng ký lưu ở Supabase. Hosting GitHub Pages. Cả hai miễn phí.

---

## Đã làm xong (không cần động vào)

- Project Supabase `tiem-xoi-mem-web`, đặt ở Singapore
- Bảng `dang_ky`, đã bật RLS, chỉ có **một** policy: cho phép GHI, **không** cho phép ĐỌC
- Đã test thật: người lạ gửi được đăng ký, nhưng đọc trả về rỗng
- `config.js` đã nối sẵn với Supabase
- Repo GitHub + GitHub Pages đã bật, trang đã sống

## Việc còn lại của bạn

| # | Việc | Ở đâu |
|---|---|---|
| 1 | Điền Zalo, email, số tài khoản | `config.js` |
| 2 | Viết lại mục "Tôi là ai" bằng giọng của mình | `index.html` |
| 3 | Thêm 3–4 ảnh bếp thật | `index.html` |
| 4 | Đọc lại chính sách hoàn tiền trong FAQ | `index.html` |
| 5 | Gắn tên miền riêng | GitHub Settings → Pages |

**Cách sửa file:** vào https://github.com/Thuannvo/tiem-xoi-mem → bấm vào file → icon bút chì → sửa → **Commit changes**. Khoảng 1 phút sau trang tự cập nhật.

---

## Xem ai đã đăng ký

https://supabase.com/dashboard/project/kincuqabjkipjnfojmqd/editor → bảng `dang_ky`

Mở bằng điện thoại và thêm vào màn hình chính như một app. Mỗi ngày mở xem một lần. Với 3 suất đợt đầu thì vậy là đủ.

Cột `trang_thai` để bạn tự quản: `moi` → `da_chuyen_khoan` → `da_hoc` (hoặc `huy`). Sửa trực tiếp trong bảng.

**Email tự động:** chưa bật, và chưa cần. Khi nào mỗi ngày vài đăng ký thì dùng Supabase Database Webhooks — nhắn tôi, tôi dựng tiếp. Giờ thêm vào chỉ là thêm một thứ có thể hỏng.

---

## Gắn tên miền riêng

Link `github.io` dùng tạm được, nhưng tên miền riêng đáng tin hơn hẳn khi bán lớp 12 triệu.

1. Mua tên miền (Namecheap, Cloudflare, hoặc nhà cung cấp Việt Nam).
2. Ở trang quản lý DNS, thêm **4 bản ghi A** — Name `@`:
   ```
   185.199.108.153
   185.199.109.153
   185.199.110.153
   185.199.111.153
   ```
   và **1 bản ghi CNAME** — Name `www` → `thuannvo.github.io`
3. GitHub → Settings → Pages → **Custom domain** → điền tên miền → Save.
4. Chờ DNS cập nhật (15 phút đến vài giờ), rồi tích **Enforce HTTPS**.

---

## Bảo mật — đọc một lần rồi thôi

Trang web dùng **publishable key** (`sb_publishable_...`). Key này công khai là đúng thiết kế — nhưng **chỉ an toàn vì** bảng đã bật RLS và chỉ cho phép ghi.

Hai điều tuyệt đối không làm:

1. **Đừng bao giờ dán `secret key` (`sb_secret_...`) vào `config.js`** hay bất kỳ file nào trong repo này. Key đó mở toàn bộ dữ liệu.
2. **Đừng thêm policy `SELECT` cho role `anon`.** Thêm vào là toàn bộ số điện thoại học viên công khai trên mạng.

Nếu sau này cần thêm bảng mới dùng chung trang web này: project đã bật sẵn "tự bật RLS cho bảng mới", nhưng vẫn phải tự viết policy cho đúng.

**Sao lưu:** Supabase → Table Editor → `dang_ky` → **Export to CSV**, mỗi tháng một lần.

---

## File trong repo

| File | Việc của nó |
|---|---|
| `index.html` | Toàn bộ trang web (HTML + CSS + JS trong một file) |
| `config.js` | Key Supabase, số tài khoản, Zalo, số suất còn lại |
| `supabase.sql` | Bản lưu câu lệnh tạo bảng — đã chạy rồi, giữ để tham chiếu |
| `README.md` | File này |
