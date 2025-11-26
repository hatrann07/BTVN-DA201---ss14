use sakila;

/*=== BT01 - ss14 ===*/
-- Tổng số tiền từng khách hàng
SELECT 
    customer_id,
    SUM(amount) AS Tong_Thanh_Toan
FROM payment
GROUP BY customer_id
ORDER BY customer_id;
-- Tổng số tiền từng khách hàng trên mỗi giao dịch
SELECT 
    payment_id,
    customer_id,
    amount,
    SUM(amount) OVER (PARTITION BY customer_id) AS Tong_Thanh_Toan_Cua_Khach
FROM payment
ORDER BY customer_id, payment_id;


/*=== BT02 - ss14 ===*/
SELECT 
    payment_id,
    customer_id,
    amount,
    -- Tính doanh thu trung bình của từng khách hàng
    AVG(amount) OVER (PARTITION BY customer_id) AS DoanhThuTrungBinh,
    -- Phân loại giao dịch so với trung bình
    CASE 
        WHEN amount > AVG(amount) OVER (PARTITION BY customer_id) THEN 'Trên trung bình'
        ELSE 'Dưới trung bình'
    END AS PhanLoai
FROM payment
ORDER BY customer_id, payment_id;


/*=== BT03 - ss14 ===*/
SELECT
    rating,
    title,
    length,
    -- Thứ hạng độ dài phim trong từng nhóm rating
    RANK() OVER (PARTITION BY rating ORDER BY length DESC) AS HangTrongRating
FROM film
ORDER BY rating, HangTrongRating;


/*=== BT04 - ss14 ===*/
SELECT
    customer_id,
    rental_date AS NgayThueHienTai,
    LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date) AS NgayThueTruocDo,
    DATEDIFF(
        rental_date,
        LAG(rental_date) OVER (PARTITION BY customer_id ORDER BY rental_date)
    ) AS SoNgayChenLech
FROM rental
ORDER BY customer_id, rental_date;


/*=== BT05 - ss14 ===*/
SELECT
    payment_id,
    customer_id,
    DATE(payment_date) AS NgayThanhToan,
    amount,
    DENSE_RANK() OVER (
        PARTITION BY DATE(payment_date)
        ORDER BY amount DESC
    ) AS HangTrongNgay
FROM payment
ORDER BY NgayThanhToan, HangTrongNgay;


/*=== BT06 - ss14 ===*/
SELECT
    payment_id,
    customer_id,
    payment_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY customer_id
        ORDER BY payment_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS TongTienTichLuy
FROM payment
ORDER BY customer_id, payment_date;


/*=== BT07 - ss14 ===*/
SELECT
    customer_id,
    SUM(amount) AS TongTien,
    RANK() OVER (
        ORDER BY SUM(amount) DESC
    ) AS Hang
FROM payment
GROUP BY customer_id
ORDER BY Hang;
