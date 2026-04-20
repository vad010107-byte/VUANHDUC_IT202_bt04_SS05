SELECT * -- giai phap 1
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';
   
   
   
   SELECT * -- giai phap 2
FROM Orders
WHERE reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);


-- 3. Bảng so sánh
-- Tiêu chí	.                     Dùng OR.              	.                         Dùng IN
-- Code sạch	.                 Dài, lặp nhiều	.                                 Ngắn gọn, dễ đọc
-- Mở rộng (20 nguyên nhân)	 Khó quản lý, dễ thiếu OR.              	. Chỉ thêm phần tử vào list
-- Hiệu năng SQL Engine	 ️Có thể tương đương nhưng parse dài	.         Thường tối ưu hơn hoặc ngang



-- giai phap tôt nhất ta sẽ dùng if 
if (reasonList == null OR reasonList.size() == 0) { return []; 
