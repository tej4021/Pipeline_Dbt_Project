
    
    create view main."customer_subscriptionCount_summary" as
    SELECT
    c.customer_id,
    COUNT(s.subscription_id) as total_subscriptions
FROM 
	main."stg_customers" c
LEFT JOIN 
	main."stg_subscriptions" s
    ON c.customer_id = s.Customer -- AND c.subscription_id = s.subscription_id
GROUP BY customer_id;