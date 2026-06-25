--data validation--

--check total records
select count(*)from  churn_analysis.customers;

-- preview imported data
select * from churn_analysis.customers limit 10;

--check Null values for total charges 
select count(*) from churn_analysis.customers where total_charges is null;

--check duplicate customer Ids
select customer_id,count(*) from churn_analysis.customers group by customer_id having count(*)>1;



