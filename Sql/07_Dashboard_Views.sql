--Overall Churn Summary
CREATE VIEW churn_analysis.churn_summary AS

SELECT

COUNT(*) AS total_customers,

COUNT(*) FILTER(WHERE churn='Yes') AS churned_customers,

COUNT(*) FILTER(WHERE churn='No') A  S retained_customers,

ROUND(
COUNT(*) FILTER(WHERE churn='Yes') * 100.0 / COUNT(*),
2
) AS churn_rate

FROM churn_analysis.customers;

SELECT *
FROM churn_analysis.churn_summary;


--Contract-wise Churn Analysis
CREATE VIEW churn_analysis.contract_churn AS

SELECT

contract,

COUNT(*) AS total_customers,

COUNT(*) FILTER(WHERE churn='Yes') AS churned_customers,

ROUND(
COUNT(*) FILTER(WHERE churn='Yes')*100.0/COUNT(*),
2
) AS churn_rate

FROM churn_analysis.customers

GROUP BY contract;



--Internet Service Churn

CREATE VIEW churn_analysis.internet_churn AS

SELECT

internet_service,

COUNT(*) AS customers,

COUNT(*) FILTER(WHERE churn='Yes') AS churned_customers

FROM churn_analysis.customers 

GROUP BY internet_service;


--Revenue Analysis

CREATE VIEW churn_analysis.revenue_analysis AS

SELECT

churn,

COUNT(*) AS customers,

SUM(total_charges) AS total_revenue,

AVG(monthly_charges) AS avg_monthly_charge

FROM churn_analysis.customers

GROUP BY churn;

--Customer Risk Segmentation

CREATE VIEW churn_analysis.customer_segments AS

SELECT

customer_id,

tenure,

monthly_charges,

contract,

churn,

CASE

WHEN tenure <= 12 THEN 'New Customer'

WHEN tenure <= 48 THEN 'Existing Customer'

ELSE 'Loyal Customer'

END AS customer_segment

FROM churn_analysis.customers;

--check created views


SELECT * FROM churn_analysis.churn_summary;

SELECT *
FROM churn_analysis.contract_churn;

select*from churn_analysis.internet_churn;
