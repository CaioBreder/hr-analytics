-- ============================================================
-- PROJECT 2: HR Analytics — IBM Dataset
-- Dataset: https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset
-- Tool: MySQL / PostgreSQL / SQLite
-- Author: Caio Breder Bernardo-de-Lima
-- ============================================================


-- ------------------------------------------------------------
-- 1. OVERVIEW: total employees, attrition count and rate
-- ------------------------------------------------------------
SELECT
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data;


-- ------------------------------------------------------------
-- 2. ATTRITION BY DEPARTMENT
-- ------------------------------------------------------------
SELECT
    Department,
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data
GROUP BY Department
ORDER BY attrition_rate_pct DESC;


-- ------------------------------------------------------------
-- 3. ATTRITION BY JOB ROLE
-- ------------------------------------------------------------
SELECT
    JobRole,
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data
GROUP BY JobRole
ORDER BY attrition_rate_pct DESC;


-- ------------------------------------------------------------
-- 4. SALARY ANALYSIS: avg monthly income by department
-- ------------------------------------------------------------
SELECT
    Department,
    ROUND(AVG(MonthlyIncome), 2)                                    AS avg_monthly_income,
    ROUND(MIN(MonthlyIncome), 2)                                    AS min_income,
    ROUND(MAX(MonthlyIncome), 2)                                    AS max_income
FROM hr_data
GROUP BY Department
ORDER BY avg_monthly_income DESC;


-- ------------------------------------------------------------
-- 5. SALARY vs ATTRITION: do lower-paid employees leave more?
-- ------------------------------------------------------------
SELECT
    Attrition,
    ROUND(AVG(MonthlyIncome), 2)                                    AS avg_monthly_income,
    ROUND(AVG(PercentSalaryHike), 2)                                AS avg_salary_hike_pct
FROM hr_data
GROUP BY Attrition;


-- ------------------------------------------------------------
-- 6. JOB SATISFACTION vs ATTRITION
-- ------------------------------------------------------------
SELECT
    JobSatisfaction,
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- ------------------------------------------------------------
-- 7. AGE GROUP ANALYSIS: attrition by age range
-- ------------------------------------------------------------
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25 - 34'
        WHEN Age BETWEEN 35 AND 44 THEN '35 - 44'
        WHEN Age BETWEEN 45 AND 54 THEN '45 - 54'
        ELSE '55+'
    END                                                             AS age_group,
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data
GROUP BY age_group
ORDER BY attrition_rate_pct DESC;


-- ------------------------------------------------------------
-- 8. TENURE ANALYSIS: attrition by years at company
-- ------------------------------------------------------------
SELECT
    CASE
        WHEN YearsAtCompany <= 1  THEN '0 - 1 year'
        WHEN YearsAtCompany <= 3  THEN '2 - 3 years'
        WHEN YearsAtCompany <= 5  THEN '4 - 5 years'
        WHEN YearsAtCompany <= 10 THEN '6 - 10 years'
        ELSE 'Over 10 years'
    END                                                             AS tenure_group,
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data
GROUP BY tenure_group
ORDER BY attrition_rate_pct DESC;


-- ------------------------------------------------------------
-- 9. WORK-LIFE BALANCE vs ATTRITION
-- ------------------------------------------------------------
SELECT
    WorkLifeBalance,
    COUNT(*)                                                        AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)             AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS attrition_rate_pct
FROM hr_data
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;


-- ------------------------------------------------------------
-- 10. HIGH-RISK EMPLOYEE PROFILE
--     Low satisfaction + low income + low work-life balance
-- ------------------------------------------------------------
SELECT
    COUNT(*)                                                        AS high_risk_employees,
    ROUND(COUNT(*) * 100.0 /
          (SELECT COUNT(*) FROM hr_data), 2)                        AS pct_of_workforce
FROM hr_data
WHERE JobSatisfaction <= 2
  AND WorkLifeBalance <= 2
  AND MonthlyIncome < (SELECT AVG(MonthlyIncome) FROM hr_data);
