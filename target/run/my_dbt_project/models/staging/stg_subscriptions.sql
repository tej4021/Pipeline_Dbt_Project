
    
    create view main."stg_subscriptions" as
    SELECT
    DISTINCT *
FROM 
	Subscriptions
WHERE 
	subscription_id	IS NOT NULL AND Customer IS NOT NULL;