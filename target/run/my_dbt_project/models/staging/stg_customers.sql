
    
    create view main."stg_customers" as
    SELECT
    DISTINCT *
FROM  
	Customers 
WHERE 
	customer_id IS NOT NULL;