
    
    create view main."stg_invoicing" as
    SELECT
    DISTINCT *
FROM 
	Invoicing 
WHERE 
	subscription_id IS NOT NULL;