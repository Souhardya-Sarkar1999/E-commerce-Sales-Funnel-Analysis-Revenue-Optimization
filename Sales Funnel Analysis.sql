SELECT * FROM `isbrdsbasparkcloud.Data_01.Project1_user_events` LIMIT 1000;

SELECT DISTINCT(event_type) FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`;

SELECT MAX(event_date) FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`;

--define the sales funnela nd different stages

WITH
  funnel_stages AS (
    SELECT
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END)
        AS stage1_views,
      COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END)
        AS stage2_carts,
      COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END)
        AS stage3_checkout,
      COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END)
        AS stage4_payment,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END)
        AS stage5_purchase
    FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`
    WHERE event_date >= TIMESTAMP(DATE_SUB(CAST('2026-02-03' AS DATE), INTERVAL 30 DAY))
  )
SELECT * FROM funnel_stages;

--- Conversion rate through the funnel

WITH
  funnel_stages AS (
    SELECT
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END)
        AS stage1_views,
      COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END)
        AS stage2_carts,
      COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END)
        AS stage3_checkout,
      COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END)
        AS stage4_payment,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END)
        AS stage5_purchase
    FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`
    WHERE event_date >= TIMESTAMP(DATE_SUB(CAST('2026-02-03' AS DATE), INTERVAL 30 DAY))
  )
SELECT
  stage1_views,
  stage2_carts,
  ROUND(stage2_carts*100/stage1_views) AS view_to_cart_conversion_rate,
  stage3_checkout,
  ROUND(stage3_checkout*100/stage2_carts) AS cart_to_checkout_conversion_rate,
  stage4_payment,
  ROUND(stage4_payment*100/stage3_checkout) AS checkout_to_payment_conversion_rate,
  stage5_purchase,
  ROUND(stage5_purchase*100/stage4_payment) AS payment_to_purchase_conversion_rate

FROM funnel_stages;


--- Funnel By Source

SELECT DISTINCT(traffic_source) FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`;

WITH source_funnel AS(

  SELECT
      traffic_source,
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END)
        AS views,
      COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END)
        AS carts,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END)
        AS purchase
    FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`
    WHERE event_date >= TIMESTAMP(DATE_SUB(CAST('2026-02-03' AS DATE), INTERVAL 30 DAY))
    GROUP BY  traffic_source
    ORDER BY purchase DESC
)
  SELECT 
    traffic_source,
    views,
    carts,
    ROUND(carts*100/views) AS view_to_cart_conversion_rate,
    purchase,
    ROUND(purchase*100/views) AS view_to_purchase_conversion_rate,
    ROUND(purchase*100/carts) AS cart_to_purchase_conversion_rate

  FROM source_funnel;


---Time to Convertion Analysis

WITH user_journey  AS(

  SELECT
      user_id,
      MIN(CASE WHEN event_type = 'page_view' THEN event_date END)
        AS view_time,
      MIN(CASE WHEN event_type = 'add_to_cart' THEN event_date END)
        AS cart_time,
      MIN(CASE WHEN event_type = 'purchase' THEN event_date END)
        AS purchase_time
    FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`
    WHERE event_date >= TIMESTAMP(DATE_SUB(CAST('2026-02-03' AS DATE), INTERVAL 30 DAY))
    GROUP BY user_id
    HAVING MIN(CASE WHEN event_type = 'purchase' THEN event_date END) IS NOT NULL
)
  SELECT
    COUNT(*) AS converted_users,

    ROUND(AVG(TIMESTAMP_DIFF(cart_time, view_time, MINUTE)), 2 ) AS avg_view_to_cart_minutes,

    ROUND(AVG(TIMESTAMP_DIFF(purchase_time, cart_time, MINUTE)), 2) AS avg_cart_to_purchase_minutes,

    ROUND(AVG(TIMESTAMP_DIFF(purchase_time, view_time, MINUTE)), 2 ) AS avg_total_journey_minutes

FROM user_journey;


--- Revenue Funnel Analysis

WITH funnel_revenue AS (
    SELECT
        COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS total_visitors,
        COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS total_buyers,
        ROUND(SUM(CASE WHEN event_type = 'purchase' THEN amount END)) AS total_revenue,
        COUNT(CASE WHEN event_type = 'purchase' THEN 1 END) AS total_orders

    FROM `isbrdsbasparkcloud.Data_01.Project1_user_events`

    WHERE event_date >= TIMESTAMP(DATE_SUB('2026-02-03', INTERVAL 30 DAY))
)

SELECT
    total_visitors,
    total_buyers,
    total_orders,
    total_revenue,
    ROUND(total_revenue / total_orders)AS avg_order_value,
    ROUND(total_revenue / total_buyers)AS revenue_per_buyer,
    ROUND(total_revenue / total_visitors) AS revenue_per_visitor
FROM funnel_revenue;






































