-- Cần tìm các phòng:
-- có trong bảng Rooms nhưng chưa từng được đặt trong bảng Bookings
-- Nói đơn giản:
-- phòng tồn tại nhưng không có booking nào.

-- | Cách                | Có nguy cơ lỗi NULL | Khuyên dùng |
-- | ------------------- | ------------------- | ----------- |
-- | NOT IN              | Có                  | Không nên   |
-- | LEFT JOIN + IS NULL | Không               | Nên dùng    |


SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (
    SELECT room_id
    FROM Bookings
    WHERE room_id IS NOT NULL
);