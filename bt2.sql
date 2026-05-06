-- Phân tích lỗi
SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;
-- đoạn code trên sai vì:Khi dùng GROUP BY hotel_id, mỗi nhóm (mỗi khách sạn) chỉ trả về 1 dòng.
-- room_name không nằm trong GROUP BY và cũng không phải hàm tổng hợp.
-- Trong 1 khách sạn có nhiều phòng -> có nhiều room_name -> MySQL không biết chọn cái nào.
-- -> Vi phạm quy tắc của ONLY_FULL_GROUP_BY nên bị lỗi.
-- code đã sửa:
SELECT 
    hotel_id,
    MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;