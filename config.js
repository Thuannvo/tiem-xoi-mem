/* =====================================================================
   CẤU HÌNH — CHỈ SỬA FILE NÀY
   Phần Supabase đã nối sẵn, đừng đổi. Chỉ sửa 4 mục bên dưới nó.
   ===================================================================== */

window.MEM_CONFIG = {

  // --- Supabase: đã nối sẵn, không cần đụng tới ---
  // Đây là "publishable key", được thiết kế để công khai.
  // An toàn vì bảng dang_ky đã bật RLS và chỉ cho phép GHI, không cho ĐỌC.
  SUPABASE_URL: "https://kincuqabjkipjnfojmqd.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_vxQjtOpsCnzlE_lSMOte5A_1Y9zBewf",


  /* ===== TỪ ĐÂY TRỞ XUỐNG LÀ PHẦN BẠN ĐIỀN ===== */

  // --- Thông tin liên hệ ---
  ZALO_SO: "09xx xxx xxx",
  EMAIL: "email@cuaban.com",

  // --- Thông tin chuyển khoản ---
  BANK: {
    chu_tai_khoan: "TÊN CHỦ TÀI KHOẢN",
    so_tai_khoan:  "0000 0000 0000",
    ngan_hang:     "Tên ngân hàng",
    noi_dung:      "Ghi: Họ tên + số Zalo"
  },

  // --- Số suất đợt đầu còn lại. Trừ dần mỗi khi có người chốt.
  //     Để 0 thì trang tự ẩn khối "suất đợt đầu". ---
  SUAT_CON_LAI: 3,

  // --- Địa điểm học ---
  DIA_DIEM: "Bếp tổng Tiệm Xôi Mềm"
};
