CREATE OR REPLACE TABLE insurance_dataset.stg_insurance AS
SELECT
    age,
    gender,
    bmi,
    no_of_children,
    discount_eligibility,
    region,
    expenses,
    premium,

    -- derived columns
    CASE
        WHEN age < 30 THEN 'young'
        WHEN age BETWEEN 30 AND 50 THEN 'adult'
        ELSE 'senior'
    END AS age_group,

    CASE
        WHEN bmi < 18.5 THEN 'underweight'
        WHEN bmi < 25 THEN 'normal'
        WHEN bmi < 30 THEN 'overweight'
        ELSE 'obese'
    END AS bmi_category

FROM insurance_dataset.raw_insurance;