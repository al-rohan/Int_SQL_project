WITH customer_last_purchase AS (
	SELECT 
		customerkey,
		cleaned_name,
		first_purchase_date,
		row_number() over(PARTITION BY customerkey ORDER BY orderdate desc) AS rn,
		orderdate,
		cohort_year 
	FROM cohort_analysis
), churned_customer AS (
	SELECT 
		customerkey,
		cleaned_name,
		orderdate AS last_purchase,
		cohort_year,
		CASE
			WHEN orderdate < (SELECT max(orderdate) FROM sales) - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status
		
	FROM customer_last_purchase 
	WHERE rn = 1 AND 
	 	first_purchase_date < (SELECT max(orderdate) FROM sales) - INTERVAL '6 months'
)
SELECT 	cohort_year ,
customer_status,
count(customerkey) AS num_customer,
sum(count(customerkey)) over(PARTITION  BY cohort_year) AS total_customer,
round(count(customerkey) / sum(count(customerkey)) over(PARTITION BY cohort_year),2)  AS status_percentage
FROM churned_customer 
GROUP BY cohort_year, customer_status 
