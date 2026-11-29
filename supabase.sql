-- =====================================================================
--  Tiệm Xôi Mềm — bảng nhận đăng ký
--  Dán toàn bộ file này vào Supabase > SQL Editor > Run
-- =====================================================================

create table if not exists public.dang_ky (
  id               uuid primary key default gen_random_uuid(),
  created_at       timestamptz not null default now(),
  ho_ten           text not null,
  zalo             text not null,
  email            text,
  goi              text not null,
  ngay_mong_muon   text,
  dia_diem_mo      text,
  da_tung_nau      text,
  ghi_chu          text,
  dong_y_ghi_hinh  boolean not null default false,

  -- trạng thái, bạn tự sửa trong bảng
  trang_thai       text not null default 'moi',   -- moi | da_chuyen_khoan | da_hoc | huy
  ghi_chu_noi_bo   text,

  -- chặn người ta gửi dữ liệu rác khổng lồ
  constraint ho_ten_len      check (char_length(ho_ten) between 1 and 100),
  constraint zalo_len        check (char_length(zalo) between 6 and 20),
  constraint email_len       check (email is null or char_length(email) <= 120),
  constraint goi_len         check (char_length(goi) between 1 and 120),
  constraint ngay_len        check (ngay_mong_muon is null or char_length(ngay_mong_muon) <= 100),
  constraint dia_diem_len    check (dia_diem_mo is null or char_length(dia_diem_mo) <= 600),
  constraint da_tung_len     check (da_tung_nau is null or char_length(da_tung_nau) <= 60),
  constraint ghi_chu_len     check (ghi_chu is null or char_length(ghi_chu) <= 800)
);

create index if not exists dang_ky_created_at_idx
  on public.dang_ky (created_at desc);


-- ---------------------------------------------------------------------
--  BẢO MẬT — phần quan trọng nhất, đừng bỏ qua
--
--  Trang web dùng "anon key", ai mở trang cũng xem được key đó.
--  Nên: chỉ cho phép GHI VÀO, tuyệt đối không cho phép ĐỌC RA.
--  Nếu cho đọc, bất kỳ ai cũng lấy được số điện thoại của mọi học viên.
--
--  Bạn vẫn đọc được bình thường trong Supabase Dashboard,
--  vì chủ project không bị RLS chặn.
-- ---------------------------------------------------------------------

alter table public.dang_ky enable row level security;

drop policy if exists "khach_gui_dang_ky" on public.dang_ky;

create policy "khach_gui_dang_ky"
  on public.dang_ky
  for insert
  to anon
  with check (true);

-- CỐ Ý KHÔNG tạo policy SELECT / UPDATE / DELETE cho anon.
-- Không có policy = không ai ngoài bạn đọc hay sửa được.


-- ---------------------------------------------------------------------
--  Xem danh sách đăng ký (chạy trong SQL Editor khi cần)
-- ---------------------------------------------------------------------
-- select created_at, ho_ten, zalo, goi, ngay_mong_muon, trang_thai
--   from public.dang_ky
--  order by created_at desc;


-- ---------------------------------------------------------------------
--  KIỂM TRA LẠI SAU KHI CHẠY (nên làm, mất 30 giây)
--  Vào Table Editor > dang_ky, góc trên phải phải thấy chữ "RLS enabled".
--  Nếu thấy "RLS disabled" thì chạy lại dòng alter table ở trên.
-- ---------------------------------------------------------------------
