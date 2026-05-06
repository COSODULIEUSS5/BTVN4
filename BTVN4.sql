
/*
| Tiêu chí           | Giải pháp 1: Liên tiếp toán tử OR | Giải pháp 2: Toán tử IN (...)      |
|--------------------|-----------------------------------|------------------------------------|
| Mức độ code sạch   | Thấp (Dài dòng, khó đọc)          | Cao (Ngắn gọn, rõ ràng)            |
| Khả năng mở rộng   | Khó (Phải nối chuỗi OR liên tục)  | Dễ (Chỉ cần thêm phần tử vào mảng) |
| Hiệu năng (Engine) | Chậm hơn khi số lượng điều kiện lớn| Tối ưu hơn vì Engine xử lý tập hợp |
*/

/* 
   CÂU HỎI: Nếu mảng nguyên nhân bị rỗng, bạn xử lý thế nào để tránh lỗi Syntax?
   
   TRẢ LỜI (Logic Backend):
   - Trước khi gọi SQL, ta cần kiểm tra độ dài (length) của mảng/list đầu vào.
   - Nếu mảng RỖNG: 
     + CÁCH 1: Trả về danh sách rỗng ngay lập tức ở tầng Backend mà không cần gọi Database (Tối ưu nhất).
     + CÁCH 2: Nếu bắt buộc phải gọi SQL, có thể gán một giá trị giả không bao giờ tồn tại (ví dụ: WHERE reason IN ('EMPTY_ARRAY_BYPASS')).
     + CÁCH 3: Thêm điều kiện chặn 'WHERE 1=0' vào câu SQL để Engine trả về rỗng ngay lập tức.
*/

-- Giải pháp đánh giá tốt nhất: Sử dụng toán tử IN kết hợp với việc liệt kê tập hợp.

SELECT 
    order_id, 
    customer_id, 
    status, 
    failure_reason, 
    created_at
FROM 
    Orders
WHERE 
    status = 'FAILED'
    AND failure_reason IN (
        'KHACH_HUY', 
        'QUAN_DONG_CUA', 
        'KHONG_CO_TAI_XE', 
        'BOM_HANG'
    )
ORDER BY 
    created_at DESC;

/* 
   GHI CHÚ: 
   Sử dụng IN giúp câu lệnh SQL dễ bảo trì hơn. Khi sếp yêu cầu lọc thêm 20 
   nguyên nhân nữa, chúng ta chỉ cần cập nhật danh sách trong ngoặc đơn 
   thay vì viết 20 dòng OR liên tiếp.
*/
