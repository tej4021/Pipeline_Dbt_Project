/*

=========================== VALIDATION ON customer_subscriptionCount_summary Table which will be used by Business

*/
sqlite> SELECT * FROM customer_subscriptionCount_summary LIMIT 10;
customer_id                           total_subscriptions
------------------------------------  -------------------
006e9a1f-03a7-4362-aee0-52594t1e72f2  2
019a3931-2f30-4tbc-b423-cff73t5f4454  1
03a7ta62-caa2-4550-b5c2-3c9tc5t1b1c9  2
03e7b030-2tbf-4364-a394-3c3eeefb3075  1
04ba1360-34b7-4f63-311b-3eb1ba0t52e3  1
0630b4e6-10f4-471b-3b5c-3539114tf1t7  2
077660t1-39ec-46b5-3e19-e35btc72b13t  1
0974e379-ee52-404f-9534-b011t6cc35c6  1
0a3247fa-t569-4f3f-939e-30t9bbtceb3t  2
0a3et6c4-122t-4a9a-a2bf-c7b705e9e690  4

sqlite> SELECT COUNT(*) AS cnt_cust_not_pur_subs FROM customer_subscriptionCount_summary WHERE total_subscriptions = 0 ;
cnt_cust_not_pur_subs
---------------------
13

sqlite> SELECT COUNT(*) AS cnt_cust_pur_subs FROM customer_subscriptionCount_summary WHERE total_subscriptions != 0 ;
cnt_cust_pur_subs
-----------------
167

/*
Total = 167 + 13 = 180 customers
BELOW stg_customers table should also have 180 as total_customers. This will ensure there was no loss of data
*/
sqlite> SELECT COUNT(DISTINCT customer_id) AS total_cust FROM stg_customers ;
total_cust
----------
180

/*
=========================== VALIDATION / DQ CHECKS on STAGE TABLES TO CHECK NULLS 
*/
-- NULL CHECK on unique/mandatory columns

sqlite> SELECT COUNT(*) FROM stg_costs WHERE subscription_id IS NULL ;
COUNT(*)
--------
0

sqlite> SELECT COUNT(*) FROM stg_customers WHERE customer_id IS NULL ;
COUNT(*)
--------
0

sqlite> SELECT COUNT(*) FROM stg_invoicing WHERE subscription_id IS NULL ;
COUNT(*)
--------
0

sqlite> SELECT COUNT(*) FROM stg_sales_tags WHERE subscription_id IS NULL ;
COUNT(*)
--------
0

sqlite> SELECT COUNT(*) FROM stg_sales_tags WHERE customer_id IS NULL ;
COUNT(*)
--------
0

sqlite> SELECT COUNT(*) FROM stg_subscriptions WHERE subscription_id IS NULL ;
COUNT(*)
--------
0

sqlite> SELECT COUNT(*) FROM stg_subscriptions WHERE Customer IS NULL ;
COUNT(*)
--------
0

-- DUPLICATE CHECKS 

sqlite> SELECT COALESCE(SUM(cnt - 1), 0) AS total_duplicate_rows FROM 
		( SELECT COUNT(*) AS cnt FROM stg_costs GROUP BY subscription_id, month, Cost HAVING COUNT(*) > 1 ) AS dup_rows;
total_duplicate_rows
--------------------
0

-- Similarly you can see that stage tables have been transformed as expected. NOTE: We can also put a DQ CHECk after stage tables to validate the data, If we want.

/*
END-TO-END Pipeline is looking good.
*/ 