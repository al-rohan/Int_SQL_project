WITH customer_ltv AS (
	SELECT 
		customerkey,
		cleaned_name,
		sum(total_net_revenue ) AS total_ltv
		
	FROM cohort_analysis
	GROUP BY 
		customerkey,
		cleaned_name
), customer_segment AS (
SELECT 
	PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER by total_ltv) AS ltv_25th_pctl,
	PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER by total_ltv) AS ltv_75th_pctl
	
FROM customer_ltv 
), segement_value AS (
SELECT 
	c.customerkey ,
	c.cleaned_name,
	c.total_ltv,

	CASE 
		WHEN c.total_ltv < ltv_25th_pctl THEN '1-low value'
		WHEN c.total_ltv > ltv_75th_pctl THEN '3-high value'
		ELSE '2-medium value'
	END AS segement

FROM customer_ltv c ,
	customer_segment cs
) 
	SELECT
    segement,
    SUM(total_ltv) AS total_ltv,
    SUM(total_ltv) / (SELECT SUM(total_ltv) FROM segement_value) AS ltv_percentage,
    COUNT(customerkey) AS customer_count,
    SUM(total_ltv) / COUNT(customerkey) AS avg_ltv
FROM segement_value
GROUP BY segement
ORDER BY total_ltv DESC
