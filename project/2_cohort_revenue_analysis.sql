SELECT 
	cohort_year ,
	sum(total_net_revenue ) AS total_revenue,
	count(DISTINCT customerkey ) AS total_customer,
	sum(total_net_revenue ) / count(DISTINCT customerkey ) AS cutomer_revenue
FROM cohort_analysis 
WHERE orderdate  = first_purchase_date 
GROUP BY cohort_year 