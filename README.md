# Trang đăng ký — Tiệm Xôi Mềm

Trang tĩnh, không cần server. Dữ liệu đăng ký lưu ở Supabase. Hosting ở GitHub Pages. Cả hai đều miễn phí.

**File trong này:**

| File | Việc của nó |
|---|---|
| `index.html` | Toàn bộ trang web |
| `config.js` | **File duy nhất bạn cần sửa** — key Supabase, số tài khoản, Zalo |
| `supabase.sql` | Dán vào Supabase để tạo bảng |
| `README.md` | File bạn đang đọc |

Tổng thời gian làm lần đầu: khoảng 30–40 phút.

---

## Bước 1 — Tạo nơi lưu dữ liệu (Supabase)

1. Vào `supabase.com`, đăng ký bằng tài khoản GitHub hoặc email. Chọn **Free**.
2. Bấm **New project**.
   - Name: `tiem-xoi-mem`
   - Database password: tự đặt, **lưu lại ở nơi an toàn** (bạn sẽ ít dùng nhưng mất là mệt)
   - Region: chọn **Southeast Asia (Singapore)** — gần Việt Nam nhất, trang chạy nhanh hơn
3. Chờ khoảng 2 phút cho project chạy xong.
4. Menu bên trái → **SQL Editor** → **New query**. Mở file `supabase.sql`, copy toàn bộ, dán vào, bấm **Run**.
5. Vào **Table Editor** → thấy bảng `dang_ky`. Kiểm tra góc trên phải có chữ **RLS enabled**. Nếu ghi *disabled* thì chạy lại file SQL.
6. Menu bên trái → **Project Settings** → **API**. Copy 2 giá trị:
   - **Project URL** → dán vào `SUPABASE_URL` trong `config.js`
   - **anon public** key → dán vào `SUPABASE_ANON_KEY` trong `config.js`

> **Về chuyện bảo mật:** anon key để lộ công khai là bình thường và đúng thiết kế — nhưng **chỉ khi** RLS bật và chỉ cho phép ghi vào. File `supabase.sql` đã làm đúng việc đó: khách gửi được đăng ký, nhưng không ai đọc được danh sách. Đừng bao giờ dán **service_role key** vào `config.js` — key đó mở toàn bộ dữ liệu.

---

## Bước 2 — Điền `config.js`

Mở `config.js`, thay hết những chỗ ghi `THAY-BANG...`:

- `SUPABASE_URL` và `SUPABASE_ANON_KEY` — từ bước 1
- `ZALO_SO`, `EMAIL` — của bạn
- `BANK` — tên ngân hàng, số tài khoản, chủ tài khoản
- `SUAT_CON_LAI` — số suất đợt đầu còn trống. Sửa mỗi khi có người chốt. Để `0` thì trang tự ẩn khối "suất đợt đầu".

Xong bước này, mở `index.html` bằng Chrome để xem thử. Form sẽ chạy thật luôn — thử gửi một đăng ký giả, rồi vào Supabase Table Editor xem có dòng mới không. Có là xong phần khó nhất.

---

## Bước 3 — Đưa lên mạng (GitHub Pages)

1. Vào `github.com`, đăng ký nếu chưa có.
2. Bấm **New repository**:
   - Name: `tiem-xoi-mem`
   - Chọn **Public** (GitHub Pages bản miễn phí cần public)
   - **Không** tích "Add a README file"
3. Ở trang repo vừa tạo, bấm **uploading an existing file**, kéo cả 4 file vào, bấm **Commit changes**.
4. Vào tab **Settings** → **Pages** (menu bên trái):
   - Source: **Deploy from a branch**
   - Branch: **main** · Folder: **/ (root)** → **Save**
5. Chờ 1–2 phút. Trang của bạn sẽ ở:
   `https://<tên-github-của-bạn>.github.io/tiem-xoi-mem/`

Sau này muốn sửa chữ hay giá: vào GitHub, bấm vào file, bấm icon bút chì, sửa, Commit. Khoảng 1 phút sau trang tự cập nhật.

---

## Bước 4 — Gắn tên miền riêng (nên làm trước khi chạy quảng cáo)

Link `github.io` dùng tạm được, nhưng tên miền riêng đáng tin hơn nhiều khi bạn bán lớp 12 triệu.

1. Mua tên miền (`tiemxoimem.com` hoặc `.vn`). Chỗ mua: Namecheap, Cloudflare, hoặc nhà cung cấp Việt Nam.
2. Ở trang quản lý DNS của tên miền, thêm:

   **4 bản ghi A** — Name `@`, trỏ tới:
   ```
   185.199.108.153
   185.199.109.153
   185.199.110.153
   185.199.111.153
   ```
   **1 bản ghi CNAME** — Name `www`, trỏ tới `<tên-github-của-bạn>.github.io`

3. Về GitHub → **Settings** → **Pages** → **Custom domain**, điền tên miền, **Save**.
4. Chờ DNS cập nhật (15 phút đến vài giờ), rồi tích **Enforce HTTPS**.

---

## Nhận được đăng ký thì làm gì

**Cách đơn giản nhất, không cần cài gì:** mở Supabase trên điện thoại, vào Table Editor → `dang_ky`, thêm vào màn hình chính như một app. Mỗi ngày mở xem một lần. Với 3 suất đợt đầu thì cách này là đủ, và không có gì để hỏng.

Cột `trang_thai` để bạn tự quản: `moi` → `da_chuyen_khoan` → `da_hoc` (hoặc `huy`). Sửa trực tiếp trong bảng.

**Khi nào cần email tự động** (lúc đã nhiều đăng ký, mỗi ngày vài cái): Supabase có **Database Webhooks** — gửi thông báo mỗi khi có dòng mới. Lúc đó nhắn tôi, tôi dựng tiếp. Đừng làm bây giờ: thêm một thứ có thể hỏng, trong khi mở bảng ra xem mất 10 giây.

---

## Việc cần làm bằng tay trên trang

Những chỗ này tôi để khung, bạn tự sửa cho giống mình:

- [ ] **Mục "Tôi là ai"** — tôi viết khung gợi ý, bạn viết lại bằng giọng của mình. Đây là phần người ta đọc kỹ nhất.
- [ ] **Ảnh bếp thật** — hiện trang chưa có ảnh nào. Thêm 3–4 ảnh bếp, nồi xôi, thành phẩm. Ảnh thật quan trọng hơn mọi câu chữ. Cách thêm: upload ảnh lên cùng repo rồi chèn `<img src="ten-anh.jpg" alt="...">`.
- [ ] **Chính sách hoàn tiền trong FAQ** — tôi để mặc định (trước 7 ngày hoàn 100%). Đọc lại xem có đúng ý bạn không.
- [ ] **Số suất đợt đầu** trong `config.js` — nhớ trừ dần.

---

## Lưu ý

- `config.js` chỉ nên chứa **anon key**, không bao giờ chứa `service_role`.
- Supabase Free đủ dùng rất lâu cho việc này. Nhưng project Free sẽ **tạm ngủ nếu không dùng 7 ngày liền** — mở dashboard một lần mỗi tuần là xong. Khi bắt đầu chạy thật thì không phải lo, vì có người truy cập.
- Nhớ sao lưu định kỳ: Supabase → Table Editor → `dang_ky` → **Export to CSV**, mỗi tháng một lần.
