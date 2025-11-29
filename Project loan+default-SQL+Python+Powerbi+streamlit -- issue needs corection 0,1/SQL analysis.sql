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



