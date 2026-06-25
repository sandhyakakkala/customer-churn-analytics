--total customers
select count(*)as total_customers from churn_analysis.customers 

--total churned customers
select count(*)as churned_customers from churn_analysis.customers where churn='Yes';

--churn rate
select count(*)filter(where churn='Yes')*100.0/count(*)from churn_analysis.customers;

--revenue loss
select sum(total_charges)as revenue_loss from churn_analysis.customers where churn='Yes';

--churn by contract 
select contract,count(*)as churn_count from churn_analysis.customers where churn='Yes' group by contract order by churn_count desc;

--avg monthly charges by churn
select churn,avg(monthly_charges)from churn_analysis.customers group by churn;

--tenure group analysis
select
case 
when tenure>=12 then '0-1 year'
when tenure>=24 then '1-2 year'
when tenure>=48 then '2-4 year' 
else '4-6 year'
end as tenure_group,
count(*)as customers
from churn_analysis.customers group by tenure_group;
