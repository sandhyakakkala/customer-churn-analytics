create table churn_analysis.customers(
customer_id varchar(20)primary key,
gender varchar(10),
senior_citizen int,
partner varchar(5),
dependents varchar(5),
tenure int,
phone_service varchar(5),
multiple_lines varchar(20),
internet_service varchar(20),
online_security varchar(20),
online_backup varchar(20),
device_protection varchar(20),
tech_support varchar(20),
streaming_tv varchar(20),
streaming_movies varchar(20),
contract varchar(30),
paperless_billing varchar(5),
payment_method varchar(50),
monthly_charges decimal(10,2),
total_charges decimal(10,2),
churn varchar(5));


select *from churn_analysis.customers;

