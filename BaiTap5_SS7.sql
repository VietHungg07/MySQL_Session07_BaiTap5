/*
Sử dụng Scalar Subquery trong SELECT để tính giá trung bình toàn bộ hệ thống (trả về 1 giá trị duy nhất), sau đó gắn giá trị này vào từng dòng của truy vấn chính.
*/
SELECT 
    c.title,
    c.price,
    c.price - (
        SELECT AVG(price) 
        FROM courses
    ) AS Price_Difference
FROM courses c;