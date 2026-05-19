-- TABLE 1: Transaction Data
CREATE TABLE credit_card (
    client_num            VARCHAR(20),
    card_category         VARCHAR(20),
    annual_fees           INT,
    activation_30_days    INT,
    customer_acq_cost     INT,
    week_start_date       DATE,
    week_num              VARCHAR(10),
    qtr                   VARCHAR(5),
    current_year          INT,
    credit_limit          DECIMAL(10,2),
    total_revolving_bal   INT,
    total_trans_amt       INT,
    total_trans_vol       INT,
    avg_utilization_ratio DECIMAL(10,3),
    use_chip              VARCHAR(20),
    exp_type              VARCHAR(50),
    interest_earned       DECIMAL(10,3),
    delinquent_acc        VARCHAR(5)
);

-- TABLE 2: Customer Data
CREATE TABLE customer (
    client_num              VARCHAR(20),
    customer_age            INT,
    gender                  VARCHAR(5),
    dependent_count         INT,
    education_level         VARCHAR(30),
    marital_status          VARCHAR(15),
    state_cd                VARCHAR(5),
    zipcode                 VARCHAR(10),
    car_owner               VARCHAR(5),
    house_owner             VARCHAR(5),
    personal_loan           VARCHAR(5),
    contact                 VARCHAR(20),
    customer_job            VARCHAR(30),
    income                  INT,
    cust_satisfaction_score INT
);