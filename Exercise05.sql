-- Tạo bảng Sales
CREATE TABLE Sales
(
    sale_id     SERIAL PRIMARY KEY,
    customer_id INT,
    amount      NUMERIC,
    sale_date   DATE
);

-- Thêm dữ liệu mẫu
INSERT INTO Sales (customer_id, amount, sale_date)
VALUES (1, 150000, '2023-10-05'),
       (2, 200000, '2023-10-15'),
       (3, 300000, '2023-10-25'),
       (1, 500000, '2023-11-02'),
       (4, 100000, '2023-09-20');

CREATE OR REPLACE PROCEDURE calculate_total_sales(
    IN start_date DATE,
    IN end_date DATE,
    OUT total NUMERIC
)
    LANGUAGE plpgsql
AS
$$
BEGIN
    SELECT SUM(amount)
    INTO total
    FROM Sales
    WHERE sale_date BETWEEN start_date AND end_date;
    IF total IS NULL THEN
        total := 0;
    end if;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Lỗi hệ thống: %', SQLERRM;
        ROLLBACK;
end;
$$;

DO
$$
    DECLARE
        v_tong_doanh_thu NUMERIC;
    BEGIN
        CALL calculate_total_sales('2023-10-01', '2023-10-31', v_tong_doanh_thu);
        RAISE NOTICE 'Tổng doanh thu từ 01/10/2023 đến 31/10/2023 là: % VNĐ', v_tong_doanh_thu;

        CALL calculate_total_sales('2023-12-01', '2023-12-31', v_tong_doanh_thu);
        RAISE NOTICE 'Tổng doanh thu từ 01/12/2023 đến 31/12/2023 là: % VNĐ', v_tong_doanh_thu;
    END;
$$;