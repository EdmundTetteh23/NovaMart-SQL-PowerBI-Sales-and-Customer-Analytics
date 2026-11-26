-- Which 3 bundles have the highest subscription volume/count?
SELECT bundle_name, category, COUNT(s.bundle_id) AS subscription_volume
FROM bundles b
INNER JOIN subscriptions s
ON b.bundle_id = s.bundle_id
INNER JOIN payments p
ON s.subscription_id = p.subscription_id
WHERE payment_status = 'Paid'
GROUP BY bundle_name, category
ORDER BY subscription_volume DESC
LIMIT 3;

-- What is the average spend per loyalty tier?
SELECT loyalty_tier, ROUND(AVG(total_value),2) AS average_spend
FROM customers c
INNER JOIN subscriptions s
ON c.customer_id = s.customer_id
INNER JOIN payments p
ON s.subscription_id = p.subscription_id
WHERE payment_status = 'Paid'
GROUP BY loyalty_tier
ORDER BY average_spend DESC;

-- How many payments failed and what methods are used?
SELECT payment_method, COUNT(payment_id) AS payment_count
FROM payments
WHERE payment_status = 'Failed'
GROUP BY payment_method
ORDER BY payment_count DESC;

-- What is the total revenue by bundle category?
SELECT category, SUM(total_value) AS total_revenue
FROM bundles b
INNER JOIN subscriptions s
ON b.bundle_id = s.bundle_id
INNER JOIN payments p
ON s.subscription_id = p.subscription_id
WHERE payment_status = 'Paid'
GROUP BY category
ORDER BY total_revenue DESC;

-- What issue types receive the lowest ratings?
SELECT issue_type, ROUND(AVG(rating),1) AS average_rating, MIN(rating) AS minimum_rating
FROM support_tickets
GROUP BY issue_type
ORDER BY average_rating
LIMIT 1;
