-- use E_commerce_dataset;

-- Q.1) From which cities are customers placing orders with our e-commerce business?
-- SELECT DISTINCT city
-- FROM ecm_customers
-- ORDER BY city;

-- Q.2) How are our different product categories performing in terms of product count, average price, minimum price, and maximum price?
-- SELECT
--     category,
--     COUNT(*) AS total_products,
--     ROUND(AVG(list_price), 2) AS average_price,
--     MIN(list_price) AS lowest_price,
--     MAX(list_price) AS highest_price
-- FROM ecm_products
-- GROUP BY category
-- ORDER BY average_price DESC;

-- Q.3) Which products belong to selected categories and are priced within a specific range, and what are their prices and seller locations?
-- SELECT
--     product_id,
--     product_name,
--     category,
--     list_price,
--     seller_city,
--     launched_on
-- FROM ecm_products
-- WHERE category IN ('Electronics', 'Fashion')
-- AND list_price BETWEEN 500 AND 5000
-- ORDER BY list_price DESC;

-- Q.4) What are the details of recent orders, including customer names, order dates, order status, payment methods, and sales channels?
-- SELECT
--     o.order_id,
--     c.full_name AS customer_name,
--     o.order_date,
--     o.status,
--     TRIM(o.payment_method) AS payment_method,
--     o.channel
-- FROM ecm_orders o
-- INNER JOIN ecm_customers c
--     ON o.customer_id = c.customer_id
-- WHERE o.order_date >= '2026-01-01'
--   AND o.order_date < '2027-01-01'
-- ORDER BY o.order_date DESC
-- LIMIT 15;

-- Q.5) How many orders has each customer placed, how many were successfully delivered, and what is the total amount they spent on delivered orders?
-- SELECT c.customer_id, c.full_name, c.city,
--     COUNT(DISTINCT o.order_id) AS total_orders,
--     COUNT(DISTINCT CASE WHEN o.status = 'delivered'
--         THEN o.order_id
--     END) AS delivered_orders,
--     ROUND(
--         SUM(
--             CASE
--                 WHEN o.status = 'delivered'
--                 THEN oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)
--                 ELSE 0
--             END
--         ), 2) AS total_spent
-- FROM ecm_customers c
-- LEFT JOIN ecm_orders o ON c.customer_id = o.customer_id
-- LEFT JOIN ecm_order_items oi ON o.order_id = oi.order_id
-- GROUP BY c.customer_id, c.full_name, c.city
-- ORDER BY total_spent DESC;

-- Q.6) What products did customers purchase in each order, how many units did they buy, what discount did they receive, and what was the final amount paid for each product?
-- SELECT
--     o.order_id, c.full_name AS customer_name,
--     p.product_name, p.category,
--     oi.quantity, oi.unit_price, oi.discount_pct,
--     ROUND(
--         oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100),
--         2
--     ) AS final_amount, o.order_date, o.status
-- FROM ecm_orders o
-- INNER JOIN ecm_customers c ON o.customer_id = c.customer_id
-- INNER JOIN ecm_order_items oi ON o.order_id = oi.order_id
-- INNER JOIN ecm_products p ON oi.product_id = p.product_id
-- ORDER BY o.order_date DESC
-- LIMIT 20;

-- Q.7) Which product categories generate the highest revenue, how many units are sold in each category, and how many orders contribute to that revenue?
-- SELECT p.category,
--     COUNT(DISTINCT o.order_id) AS total_orders,
--     SUM(oi.quantity) AS units_sold,
--     ROUND(
--         SUM(
--             oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2
--     ) AS total_revenue
-- FROM ecm_orders o
-- INNER JOIN ecm_order_items oi ON o.order_id = oi.order_id
-- INNER JOIN ecm_products p ON oi.product_id = p.product_id
-- WHERE o.status = 'delivered'
-- GROUP BY p.category
-- ORDER BY total_revenue DESC;

-- Q.8) How much revenue does the e-commerce business generate every month, and how does its monthly sales performance change over time?
-- SELECT
--     YEAR(o.order_date) AS order_year,
--     MONTH(o.order_date) AS order_month,
--     MONTHNAME(o.order_date) AS month_name,
--     COUNT(DISTINCT o.order_id) AS total_orders,
--     ROUND(
--         SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2
--     ) AS monthly_revenue,
--     ROUND(
--         AVG(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)), 2
--     ) AS average_item_value
-- FROM ecm_orders o
-- INNER JOIN ecm_order_items oi ON o.order_id = oi.order_id 
-- WHERE o.status = 'delivered'
-- GROUP BY
--     YEAR(o.order_date), MONTH(o.order_date), MONTHNAME(o.order_date)
-- ORDER BY
--     order_year, order_month;

-- Q.9) Which payment methods and sales channels are most commonly used by customers, and how many orders are successfully delivered or cancelled through each combination?
-- SELECT
--     TRIM(o.payment_method) AS payment_method,
--     o.channel,
--     COUNT(*) AS total_orders,
--     SUM(
--         CASE
--             WHEN o.status = 'delivered' THEN 1
--             ELSE 0
--         END
--     ) AS delivered_orders,
--     SUM(
--         CASE
--             WHEN o.status = 'cancelled' THEN 1
--             ELSE 0
--         END
--     ) AS cancelled_orders
-- FROM ecm_orders o GROUP BY TRIM(o.payment_method), o.channel
-- ORDER BY total_orders DESC;

-- Q.10) Which payment methods have the highest order cancellation rate, and which payment methods are used for the most orders?
-- SELECT
--     TRIM(payment_method) AS payment_method,
--     COUNT(order_id) AS total_orders,
-- SUM(CASE
--             WHEN status = 'cancelled' THEN 1
--             ELSE 0
--         END
--     ) AS cancelled_orders,

--     ROUND(
--         SUM(CASE
--                 WHEN status = 'cancelled' THEN 1
--                 ELSE 0
--             END) * 100.0 / COUNT(order_id),2) AS cancellation_rate

-- FROM ecm_orders
-- GROUP BY TRIM(payment_method)
-- ORDER BY cancellation_rate DESC;

-- Q.11) Do Prime customers place more orders and generate higher average order values than non-Prime customers?
-- WITH order_totals AS (
--     SELECT o.order_id, o.customer_id, o.status,
--         SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)) AS order_value
--     FROM ecm_orders o INNER JOIN ecm_order_items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.customer_id, o.status)

-- SELECT CASE
--         WHEN c.is_prime = 1 THEN 'Prime' ELSE 'Non-Prime'
--     END AS customer_type,

--     COUNT(DISTINCT ot.order_id) AS total_orders,

--     SUM(CASE
--             WHEN ot.status = 'delivered' THEN 1 ELSE 0
--         END) AS delivered_orders,

--     ROUND(AVG(CASE
--                 WHEN ot.status = 'delivered' THEN ot.order_value END), 2) AS average_order_values

-- FROM ecm_customers c LEFT JOIN order_totals ot ON c.customer_id = ot.customer_id
-- GROUP BY c.is_prime ORDER BY average_order_value DESC;

-- Q.12) How long does the company take to deliver orders, and which orders experience the longest delivery times?
-- SELECT
--     o.order_id,
--     c.full_name AS customer_name,
--     o.order_date,
--     o.delivered_date,
--     DATEDIFF(
--         o.delivered_date,
--         o.order_date
--     ) AS delivery_days,
--     o.channel
-- FROM ecm_orders o
-- INNER JOIN ecm_customers c
--     ON o.customer_id = c.customer_id
-- WHERE o.status = 'delivered'
--   AND o.delivered_date IS NOT NULL
-- ORDER BY delivery_days DESC
-- LIMIT 20;

-- Q.13) How effective are different coupon codes in generating delivered orders and revenue compared with orders placed without coupons?
-- WITH order_totals AS (
--     SELECT o.order_id,
--         COALESCE(o.coupon_code, 'No Coupon') AS coupon,
--         SUM(
--             oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)
--         ) AS order_value
--     FROM ecm_orders o
--     INNER JOIN ecm_order_items oi
--         ON o.order_id = oi.order_id
--     WHERE o.status = 'delivered'
--     GROUP BY
--         o.order_id, o.coupon_code)

-- SELECT
--     coupon,
--     COUNT(*) AS total_orders,
--     ROUND(SUM(order_value), 2) AS total_revenue,
--     ROUND(AVG(order_value), 2) AS average_order_value
-- FROM order_totals GROUP BY coupon ORDER BY total_revenue DESC;

-- Q.14) What are the most common reasons for product returns, and how much refund amount does the company provide for each return reason?
-- SELECT
--     reason,
--     COUNT(*) AS total_returns,
--     COUNT(refund_amount) AS known_refunds,
--     ROUND(
--         SUM(COALESCE(refund_amount, 0)),2
-- ) AS total_refund_amount,
--     ROUND(
--         AVG(refund_amount),
--         2
--     ) AS average_refund_amount
-- FROM ecm_returns
-- GROUP BY reason
-- ORDER BY total_returns DESC;

-- Q.15) Which product categories have the highest return rates among delivered products, and how many products were sold and returned in each category?
-- SELECT
--     p.category,
--     COUNT(DISTINCT oi.item_id) AS total_items_sold,
--     COUNT(DISTINCT r.item_id) AS returned_items,
--     ROUND(
--         COUNT(DISTINCT r.item_id) * 100.0 /
--         NULLIF(COUNT(DISTINCT oi.item_id), 0),
--         2
--     ) AS return_percentage
-- FROM ecm_orders o
-- INNER JOIN ecm_order_items oi
--     ON o.order_id = oi.order_id
-- INNER JOIN ecm_products p
--     ON oi.product_id = p.product_id
-- LEFT JOIN ecm_returns r
--     ON oi.item_id = r.item_id
-- WHERE o.status = 'delivered'
-- GROUP BY p.category
-- ORDER BY return_percentage DESC;

-- Q.16) Which products have a listed price higher than the average price of all products in the catalogue?
-- SELECT
--     product_id,
--     product_name,
--     category,
--     list_price
-- FROM ecm_products
-- WHERE list_price > (
--     SELECT AVG(list_price)
--     FROM ecm_products
-- )
-- ORDER BY list_price DESC;

-- Q.17) Which customers have spent more on delivered orders than the average spending of all customers?
-- WITH customer_spending AS (
--     SELECT
--         c.customer_id, c.full_name, c.city,
--         COALESCE(SUM(
--                 CASE
--                     WHEN o.status = 'delivered'
--                     THEN oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)
--                     ELSE 0
--                 END), 0
--         ) AS total_spent
--     FROM ecm_customers c
--     LEFT JOIN ecm_orders o ON c.customer_id = o.customer_id
--     LEFT JOIN ecm_order_items oi ON o.order_id = oi.order_id
--     GROUP BY c.customer_id, c.full_name, c.city)

-- SELECT
--     customer_id, full_name, city, ROUND(total_spent, 2) AS total_spent
-- FROM customer_spending WHERE total_spent > (
--     SELECT AVG(total_spent) FROM customer_spending)
-- ORDER BY total_spent DESC;

-- Q.18) Which customer orders contain at least one returned product, and what are their order details?
-- SELECT
--     o.order_id,
--     c.full_name AS customer_name,
--     o.order_date,
--     o.status
-- FROM ecm_orders o
-- INNER JOIN ecm_customers c
--     ON o.customer_id = c.customer_id
-- WHERE EXISTS (
--     SELECT 1
--     FROM ecm_order_items oi
--     INNER JOIN ecm_returns r
--         ON oi.item_id = r.item_id
--     WHERE oi.order_id = o.order_id
-- )
-- ORDER BY o.order_date DESC;

-- Q.19) Which are the top three best-selling products in each category based on the total quantity sold?
-- WITH product_sales AS (
--     SELECT
--         p.product_id, p.product_name, p.category, SUM(oi.quantity) AS units_sold
--     FROM ecm_products p
--     INNER JOIN ecm_order_items oi ON p.product_id = oi.product_id
--     INNER JOIN ecm_orders o ON oi.order_id = o.order_id
--     WHERE o.status = 'delivered'
--     GROUP BY
--         p.product_id, p.product_name, p.category),

-- ranked_products AS (
--     SELECT
--         product_id, product_name, category, units_sold,
--         ROW_NUMBER() OVER (PARTITION BY category ORDER BY units_sold DESC, product_id) AS product_rank
--     FROM product_sales)

-- SELECT
--     category, product_name, units_sold, product_rank
-- FROM ranked_products WHERE product_rank <= 3
-- ORDER BY category, product_rank;

--  Q.20) What is the monthly revenue of the company, and how does the total cumulative revenue increase over time?
-- WITH monthly_sales AS (
--     SELECT
--         DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
--         SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct / 100)
--         ) AS monthly_revenue
--     FROM ecm_orders o
--     INNER JOIN ecm_order_items oi ON o.order_id = oi.order_id WHERE o.status = 'delivered'
--     GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
-- )

-- SELECT
--     sales_month, ROUND(monthly_revenue, 2) AS monthly_revenue,
--     ROUND(
--         SUM(monthly_revenue) OVER (
--             ORDER BY sales_month
--             ROWS BETWEEN UNBOUNDED PRECEDING
--             AND CURRENT ROW), 2
--     ) AS cumulative_revenue
-- FROM monthly_sales ORDER BY sales_month;

-- Q.21) How can the company create a customer feedback table that stores ratings and comments while ensuring that the data entered is valid?
-- CREATE TABLE ecm_customer_feedback (
--     feedback_id INT AUTO_INCREMENT PRIMARY KEY,
--     customer_id INT NOT NULL,
--     rating INT NOT NULL,
--     feedback_text VARCHAR(500) NOT NULL,
--     feedback_date DATE DEFAULT (CURRENT_DATE),

--     CONSTRAINT chk_rating
--         CHECK (rating BETWEEN 1 AND 5),

--     CONSTRAINT fk_feedback_customer
--         FOREIGN KEY (customer_id)
--         REFERENCES ecm_customers(customer_id)
-- );
-- ALTER TABLE ecm_customer_feedback
-- ADD feedback_source VARCHAR(30);
-- SELECT * FROM ecm_customer_feedback;

-- Q.22) How can the company add new customer feedback, modify an existing feedback record, and safely remove unwanted feedback?
-- START TRANSACTION;

-- -- Insert new feedback
-- INSERT INTO ecm_customer_feedback
--     (customer_id, rating, feedback_text, feedback_source)
-- VALUES
--     (1001, 5, 'Good product and fast delivery', 'Website');

-- -- Store the newly generated ID
-- SET @new_feedback_id = LAST_INSERT_ID();

-- -- Update the feedback
-- UPDATE ecm_customer_feedback
-- SET
--     rating = 4,
--     feedback_text = 'Good product and delivery experience'
-- WHERE feedback_id = @new_feedback_id;

-- -- Delete the feedback
-- DELETE FROM ecm_customer_feedback WHERE feedback_id = @new_feedback_id;

-- -- Reverse all changes
-- ROLLBACK;

-- Q.23) How can the company improve the performance of searches that frequently filter orders by order date and status?
-- CREATE INDEX idx_orders_date_status
-- ON ecm_orders(order_date, status);
-- EXPLAIN
-- SELECT
--     order_id,
--     customer_id,
--     order_date,
--     status
-- FROM ecm_orders
-- WHERE order_date >= '2026-01-01'
--   AND status = 'delivered';

-- Q.24) How can the company create a reusable report that displays category-wise units sold and revenue without writing the same complex query repeatedly?
-- CREATE OR REPLACE VIEW vw_category_sales AS
-- SELECT
--     p.category,
--     SUM(oi.quantity) AS units_sold,
--     COUNT(DISTINCT o.order_id) AS total_orders,
--     ROUND(
--         SUM(
--             oi.quantity * oi.unit_price *
--             (1 - oi.discount_pct / 100)
--         ), 2
--     ) AS total_revenue
-- FROM ecm_orders o
-- INNER JOIN ecm_order_items oi ON o.order_id = oi.order_id
-- INNER JOIN ecm_products p ON oi.product_id = p.product_id
-- WHERE o.status = 'delivered'
-- GROUP BY p.category;
-- SELECT * FROM vw_category_sales
-- ORDER BY total_revenue DESC;

-- Q.25) How can the company automate customer order reports, automatically record newly created returns?
-- DELIMITER //

-- CREATE PROCEDURE GetCustomerOrders(
--     IN p_customer_id INT
-- )
-- BEGIN

--     SELECT
--         order_id, order_date,
--         status,
--         channel,
--         payment_method
--     FROM ecm_orders
--     WHERE customer_id = p_customer_id
--     ORDER BY order_date DESC;

-- END //
-- DELIMITER ;
-- CALL GetCustomerOrders(1001);

-- Trigger for return tracking
-- CREATE TABLE ecm_return_audit (
--     audit_id INT AUTO_INCREMENT PRIMARY KEY,
--     return_id INT NOT NULL,
--     item_id INT NOT NULL,
--     action_type VARCHAR(30),
--     action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- DELIMITER //

-- CREATE TRIGGER after_return_insert
-- AFTER INSERT ON ecm_returns
-- FOR EACH ROW
-- BEGIN

--     INSERT INTO ecm_return_audit
--         (return_id, item_id, action_type)
--     VALUES
--         (NEW.return_id, NEW.item_id, 'RETURN ADDED');

-- END //

-- DELIMITER ;

