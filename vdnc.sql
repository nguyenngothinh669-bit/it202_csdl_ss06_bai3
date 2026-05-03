/* 1. THIẾT KẾ LOGIC (I/O & LUỒNG):
--------------------------------------------------------------------------------
- Đầu vào (Input): Bảng dữ liệu 'Bookings' chứa thông tin user_id và status.
- Thách thức: 
    Trong cùng một nhóm (GROUP BY user_id), ta cần tính toán hai loại con số khác nhau:
    1. Tổng số đơn (không điều kiện).
    2. Tổng số đơn bị hủy (có điều kiện status = 'CANCELLED').

- Giải pháp "Phối hợp hàm tổng hợp và rẽ nhánh":
    Ta sẽ sử dụng kỹ thuật 'Conditional Aggregation' (Tổng hợp có điều kiện). 
    Thay vì chỉ đếm đơn thuần, ta dùng cấu trúc CASE WHEN bên trong hàm SUM hoặc COUNT:
    
    Ý tưởng: 
    - Nếu status là 'CANCELLED', ta gán cho nó giá trị 1.
    - Nếu status khác 'CANCELLED', ta gán cho nó giá trị 0.
    - Sau đó, hàm SUM() sẽ cộng tất cả các giá trị 1 này lại, kết quả chính là 
      tổng số đơn bị hủy của user đó.

2. TRIỂN KHAI CÂU LỆNH SQL:
--------------------------------------------------------------------------------
*/

-- TRUY VẤN TRUY QUÉT TÀI KHOẢN ĐẦU CƠ:

SELECT 
	user_id , 
    COUNT(*) AS total_bookings, 
    SUM(
		CASE 
			WHEN status_bookings = 'CANCELLED' THEN 1
            ELSE 0 
		END) AS total_cancelled 
FROM Bookings 
GROUP BY user_id 
HAVING total_bookings >= 10 AND total_cancelled > 5 ; 
    