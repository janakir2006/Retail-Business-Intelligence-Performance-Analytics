\copy geolocation(zip_code_prefix, lat, lng, city, state) FROM 'datasets/processed/geolocation_clean.csv' CSV HEADER;
\copy customers(customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state) FROM 'datasets/processed/customers_clean.csv' CSV HEADER;
\copy sellers(seller_id, seller_zip_code_prefix, seller_city, seller_state) FROM 'datasets/processed/sellers_clean.csv' CSV HEADER;
\copy products(product_id, product_category_name, product_name_length, product_description_length, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm, product_category_name_english) FROM 'datasets/processed/products_clean.csv' CSV HEADER;
\copy orders(order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date, delivery_days, delivery_delay_days, is_late_delivery) FROM 'datasets/processed/orders_clean.csv' CSV HEADER;
\copy order_items(order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value, item_total_value) FROM 'datasets/processed/order_items_clean.csv' CSV HEADER;
\copy order_payments(order_id, payment_sequential, payment_type, payment_installments, payment_value) FROM 'datasets/processed/payments_clean.csv' CSV HEADER;
\copy order_reviews(review_id, order_id, review_score, review_comment_title, review_comment_message, review_creation_date, review_answer_timestamp) FROM 'datasets/processed/reviews_clean.csv' CSV HEADER;
