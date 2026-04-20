/*
Giải pháp kiến trúc: Giải thích công cụ SQL (Từ khóa nào) bạn sẽ dùng để có thể chủ động rẽ nhánh logic và tự tạo ra cột ảo Xep_Hang ngay trong quá trình SELECT.
*/
-- công cụ sql: case end để tạo cấu trúc rẽ nhánh
/*
Xử lý ngoại lệ: Giải thích luồng bắt dữ liệu NULL của bạn.
*/
-- dùng is null rồi gán 'khách hàng mới'

SELECT Tên_Khách_Hàng , 
	CASE 
		WHEN total_orders IS NULL THEN 'Khách hàng mới'
		WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500  THEN 'Vàng'
        ELSE 'Bạc'
	END AS Xep_Hang
FROM Users 

        