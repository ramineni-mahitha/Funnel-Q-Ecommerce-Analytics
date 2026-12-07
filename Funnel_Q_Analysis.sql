Funnel Q – E-commerce User Journey and Conversion Analytics
Part 2: SQL – User Behavior Analysis
Query 1: Total Website Sessions
Objective: To calculate the total number of unique website sessions.
SQL Query:
SELECT COUNT(DISTINCT session_id) AS total_sessions
FROM funnel_events;
Result: 2,205 unique website sessions.
Explanation: This query counts each unique session only once, even if multiple events occur during the same session.
Query 2: Product View Sessions
SQL Query:
SELECT COUNT(DISTINCT session_id) AS product_view_sessions
FROM funnel_events
WHERE event_name = 'view_item';
Result: 1,826
Query 3: Add-to-Cart Sessions
SQL Query:
SELECT COUNT(DISTINCT session_id) AS add_to_cart_sessions
FROM funnel_events
WHERE event_name = 'add_to_cart';
Result: 565
Query 4: Checkout Sessions
SQL Query:
SELECT COUNT(DISTINCT session_id) AS checkout_sessions
FROM funnel_events
WHERE event_name = 'begin_checkout';
Result: 263
Query 5: Count Purchase Sessions
SELECT COUNT(DISTINCT session_id) AS purchase_sessions
FROM funnel_events
WHERE event_name = 'purchase';
Result: 116 purchase sessions
Query 6: Purchase Conversion Rate by Device
SELECT
    device_type,
    COUNT(DISTINCT session_id) AS total_sessions,
    COUNT(DISTINCT CASE
        WHEN event_name = 'purchase' THEN session_id
    END) AS purchase_sessions,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN event_name = 'purchase' THEN session_id
        END) / COUNT(DISTINCT session_id), 2
    ) AS conversion_rate_percentage
FROM funnel_events
GROUP BY device_type
ORDER BY conversion_rate_percentage DESC;
Result – Purchase Conversion Rate by Device
Device Type	Total Sessions	Purchase Sessions	Conversion Rate (%)
Unknown	35	4	11.43
Desktop	527	43	8.16
Tablet	116	5	4.31
Mobile	1556	64	4.11
Observation: Unknown device type has the highest conversion rate (11.43%), while Mobile has the lowest conversion rate (4.11%).
Query 7: Purchase Conversion Rate by Traffic Source
SELECT
    traffic_source,
    COUNT(DISTINCT session_id) AS total_sessions,
    COUNT(DISTINCT CASE
        WHEN event_name = 'purchase' THEN session_id
    END) AS purchase_sessions,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN event_name = 'purchase' THEN session_id
        END) / COUNT(DISTINCT session_id), 2
    ) AS conversion_rate_percentage
FROM funnel_events
GROUP BY traffic_source
ORDER BY conversion_rate_percentage DESC;
Result – Purchase Conversion Rate by Traffic Source
Traffic Source	Total Sessions	Purchase Sessions	Conversion Rate (%)
Referral	164	11	6.71
Organic Search	558	33	5.91
Paid Search	537	29	5.40
Email	209	11	5.26
Direct	395	20	5.06
Social	342	12	3.51
Observation: Referral traffic has the highest purchase conversion rate (6.71%), while Social traffic has the lowest (3.51%).


Query 8: Weekly Purchase Revenue Trend
SELECT
    strftime(
        '%Y-%W',
        substr(event_date, 7, 4) || '-' ||
        substr(event_date, 4, 2) || '-' ||
        substr(event_date, 1, 2)
    ) AS week,
    ROUND(SUM(purchase_amount), 2) AS weekly_revenue
FROM funnel_events
WHERE event_name = 'purchase'
GROUP BY week
ORDER BY week;
Result – Weekly Purchase Revenue Trend
Week	    Weekly Revenue (USD)
2026-17	                223.70
2026-18	                582.48
2026-19	                554.17
2026-20	             1,101.12
2026-21	             2,600.44
2026-22	             1,156.45
2026-23	               914.18
2026-24	               826.71
2026-25	                708.29
2026-26	                268.95
2026-27	                788.78
2026-28	                1,756.47
2026-29	                1,319.56
2026-30	                  269.96
2026-31	                  812.48
2026-32	                 1,375.30
2026-33	                   634.17
2026-34	                  1,595.89
2026-35	                  2,196.44
2026-36	                  1,189.72
2026-37	                    851.17
2026-38	                 1,263.84
2026-39	                 1,182.58
2026-40	                 1,006.76
2026-41	                   929.41
2026-42	                   596.61
2026-43	                   651.98
Total Purchase Revenue: $27,357.61
Observation: Week 2026-21 recorded the highest revenue ($2,600.44), while week 2026-17 recorded the lowest revenue ($223.70).
 

