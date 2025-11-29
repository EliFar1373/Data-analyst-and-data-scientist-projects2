create database finance_p;
use finance_p;

CREATE TABLE loan_data (
    ID                         INT,
    year                     INT,
    loan_limit                 VARCHAR(50),
    Gender                     VARCHAR(20),
    approv_in_adv              VARCHAR(50),
    loan_type                  VARCHAR(50),
    loan_purpose               VARCHAR(100),
    Credit_Worthiness          VARCHAR(50),
    open_credit                VARCHAR(50),
    business_or_commercial     VARCHAR(50),
    loan_amount                INT,
    rate_of_interest           FLOAT,
    Interest_rate_spread       FLOAT,
    Upfront_charges            FLOAT,
    term                       FLOAT,
    Neg_ammortization          VARCHAR(20),
    interest_only              VARCHAR(20),
    lump_sum_payment           VARCHAR(20),
    property_value             FLOAT,
    construction_type          VARCHAR(50),
    occupancy_type             VARCHAR(50),
    Secured_by                 VARCHAR(50),
    total_units                VARCHAR(20),
    income                     FLOAT,
    credit_type                VARCHAR(50),
    Credit_Score               INT,
    Applicant_credit_type   VARCHAR(50),
    age                        VARCHAR(20),
    submission_of_application  VARCHAR(50),
    LTV                        FLOAT,
    Region                     VARCHAR(50),
    Security_Type              VARCHAR(50),
    Status                     INT,
    dtir1                      FLOAT,
    PRIMARY KEY (ID)
);

select * from loan_data;

select Region ,;

select rate_of_interest ,Credit_Score,Interest_rate_spread 
from loan_data;

select 
case
   when Credit_Score<500 then 'Poor'
   when Credit_Score between 500 and 699 then '	Fair'
   when Credit_Score between 670 and 739 then 'Good'
   when Credit_Score between 740 and 799 then 'Very Good'
   else 'Excelent'
   End as Credit_band,
Round(AVG(rate_of_interest),2) as avg_intrest,
Round(AVG(Interest_rate_spread),2) as avg_spread,
count(*) total_loan
from loan_data
group by Credit_band
order by avg_intrest;

select age,status
from loan_data where status=1;

-- age group bias
use finance_p;
SELECT age,
       COUNT(*) AS total_approved 
FROM loan_data
where status=1
GROUP BY age;

-- Approved by loan purpose
select loan_purpose,status, count(*)
from loan_data
where status=1
group by loan_purpose;

-- Gender bias approved status

select * from loan_data;
select Gender,count(*),status
from loan_data
where status=1
group by Gender;




select * from loan_data;
















create view default_region as
select Region, status,count(*)
from loan_data
where status=0
group by region;

select * from default_region ;

select sum(loan_amount) from loan_data ;


select Region, count(*) as total_loans,
sum(status=0) as total_defaults,
round(sum(status-0)/count(*),2) as default_rate 
from loan_data 
group by Region,loan_type
ORDER BY default_rate DESC;





select rate_of_interest,loan_amount, 
(loan_amount * rate_of_interest/100) as income 
from loan_data;

select sum(loan_amount * rate_of_interest/100) as xpected_interest_income 
from loan_data where status=1;







select year, 
count(*) total_loan,
sum(status=0) as total_default,
round(sum(status=0)/count(*),2) as default_rate
from loan_data
group by year
order by year;







select Region,loan_type,Security_Type, count(*) from loan_data
group by Region, loan_type, Security_Type;

-- High Risk loan identification
select * from loan_data where Credit_Score < 620
 AND LTV > 0.9 AND dtir1 > 0.45
AND Status = 0;

select * from loan_data;
SELECT 
    loan_type,
    AVG(Interest_rate_spread) AS avg_spread,
    AVG(rate_of_interest) AS avg_rate
FROM loan_data
WHERE Status = 1
GROUP BY loan_type;




