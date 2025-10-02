
    
    create view main."stg_costs" as
    SELECT
    DISTINCT *
FROM 
	Costs 
WHERE 
	subscription_id IS NOT NULL;