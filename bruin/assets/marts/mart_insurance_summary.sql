CREATE OR REPLACE TABLE insurance_dataset.mart_insurance_summary AS
SELECT
    region,
    age_group,
    discount_eligibility,

    COUNT(*) AS total_customers,
    AVG(expenses) AS avg_expenses,
    AVG(premium) AS avg_premium

FROM insurance_dataset.stg_insurance
GROUP BY 1,2,3;