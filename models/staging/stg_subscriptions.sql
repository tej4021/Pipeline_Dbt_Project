SELECT
    DISTINCT *
FROM 
	Subscriptions
WHERE 
	subscription_id	IS NOT NULL AND Customer IS NOT NULL
