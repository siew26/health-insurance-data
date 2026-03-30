CREATE OR REPLACE TABLE insurance_dataset.mart_insurance_trend AS
SELECT
    age,
    AVG(expenses) AS avg_expenses
FROM insurance_dataset.stg_insurance
group by 1
