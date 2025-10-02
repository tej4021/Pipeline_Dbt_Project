
    
    create view main."stg_sales_tags" as
    SELECT
    DISTINCT *
FROM 
	Sales_tags 
WHERE 
	subscription_id	IS NOT NULL AND customer_id IS NOT NULL;