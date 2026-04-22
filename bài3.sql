/*
NOT EXISTS nhanh hơn vì có cơ chế "short-circuit" (dừng sớm):

- Với mỗi user trong Students, DB sẽ kiểm tra bảng Payments.
- Chỉ cần tìm thấy 1 payment trong năm 2024 - dừng ngay, không quét tiếp.
- Nhờ đó giảm rất nhiều số lần đọc dữ liệu.

Ngược lại, NOT IN:
- Phải xử lý toàn bộ tập dữ liệu (không dừng sớm)
- Tốn CPU, RAM hơn và dễ lỗi nếu có NULL

vậy:
- NOT EXISTS tối ưu hơn cho dữ liệu lớn (5 triệu users)
- Bạn B đúng về hiệu năng.
*/

select s.email
from students s
where not exists (
    select 1
    from payments p
    where p.student_id = s.id
      and p.payment_date >= '2024-01-01'
      and p.payment_date < '2025-01-01'
);