CREATE DATABASE IF NOT EXISTS order_management;
USE order_management;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    note TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO orders (user_id, total_amount, status, note) VALUES
(1, 2500000, 'COMPLETED', 'giao nhanh giúp em gấp'),
(2, 4500000, 'PROCESSING', NULL),
(3, 1500000, 'COMPLETED', 'bình thường'),
(NULL, 3000000, 'PROCESSING', 'đơn hệ thống tự sinh'),
(5, 5200000, 'SHIPPED', 'gấp giao trong ngày'),
(6, 4100000, 'CANCELLED', 'gấp nhưng hủy'),
(NULL, 3900000, 'PROCESSING', NULL),
(7, 2800000, 'COMPLETED', 'gấp xử lý'),
(8, 4990000, 'PROCESSING', 'auto generated system order'),
(9, 2000000, 'COMPLETED', NULL),
(NULL, 4800000, 'SHIPPED', 'gấp hệ thống'),
(10, 2100000, 'CANCELLED', 'gấp'),
(11, 3200000, 'PROCESSING', NULL),
(NULL, 4600000, 'COMPLETED', 'system order auto'),
(12, 5100000, 'PROCESSING', 'gấp cao ưu tiên');

-- =========================================
-- BACKEND VALIDATION LOGIC (GIẢ LẬP)
-- =========================================

-- if (page <= 0 OR page IS NULL)
--     page = 1
--
-- limit = 20
-- offset = (page - 1) * 20
--
-- NOTE:
-- Backend bắt buộc validate page trước khi truyền xuống SQL
-- tránh OFFSET âm hoặc bypass pagination

SELECT
    o.order_id,
    o.user_id,
    o.total_amount,
    o.status,
    o.note,
    o.created_at,

    -- Cột ảo cảnh báo mức độ đơn hàng
    CASE
        WHEN o.total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level

FROM orders o

WHERE
    -- Điều kiện 1: giới hạn giá trị hợp lệ
    o.total_amount BETWEEN 2000000 AND 5000000

    -- Điều kiện 2: loại đơn bị hủy
    AND o.status <> 'CANCELLED'

    -- Điều kiện 3: bộ lọc kép (QUAN TRỌNG - PHẢI NHÓM OR)
    AND (
        o.note LIKE '%gấp%'
        OR o.user_id IS NULL
    )

-- Ưu tiên đơn lớn trước
ORDER BY o.total_amount DESC

-- Phân trang: Trang 3
LIMIT 20 OFFSET 40;