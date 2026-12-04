select * from commerce ;

###1. Total Website Sessions
select 
    COUNT(DISTINCT session_id) AS total_sessions
FROM commerce
WHERE event_name = 'session_start';

###2. Sessions Involving Product Views
SELECT 
    COUNT(DISTINCT session_id) AS product_view_sessions
FROM commerce 
WHERE event_name = 'view_item';

###3. Sessions Reaching Add to Cart
SELECT 
    COUNT(DISTINCT session_id) AS add_to_cart_sessions
FROM commerce 
WHERE event_name = 'add_to_cart';


###4. Sessions Reaching Checkout
SELECT 
    COUNT(DISTINCT session_id) AS checkout_sessions
FROM commerce 
WHERE event_name = 'begin_checkout';

###5. Sessions Completing Purchases
SELECT 
    COUNT(DISTINCT session_id) AS purchase_sessions
FROM commerce
WHERE event_name = 'purchase';

###6. Conversion Rate by Traffic Source
SELECT
    traffic_source,
    COUNT(DISTINCT session_id) AS total_sessions,
    COUNT(DISTINCT CASE
        WHEN event_name = 'purchase' THEN session_id
    END) AS purchase_sessions,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN event_name = 'purchase' THEN session_id
        END) * 100.0
        / COUNT(DISTINCT session_id),
        2
    ) AS conversion_rate
FROM commerce
GROUP BY traffic_source
ORDER BY conversion_rate DESC;

### 7. Conversion Rate by Device
SELECT
    device_type,
    COUNT(DISTINCT session_id) AS total_sessions,
    COUNT(DISTINCT CASE
        WHEN event_name = 'purchase' THEN session_id
    END) AS purchase_sessions,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN event_name = 'purchase' THEN session_id
        END) * 100.0
        / COUNT(DISTINCT session_id),
        2
    ) AS conversion_rate
FROM commerce 
GROUP BY device_type
ORDER BY conversion_rate DESC;

###8. Purchase Revenue
SELECT
    ROUND(
        SUM(
            CASE
                WHEN event_name = 'purchase'
                THEN CAST(NULLIF(purchase_amount_usd, 'Unknown') AS DECIMAL(10,2))
                ELSE 0
            END
        ),
        2
    ) AS purchase_revenue
FROM commerce ;

