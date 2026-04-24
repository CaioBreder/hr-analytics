# HR Analytics — IBM Dataset

Exploratory analysis of employee attrition at a tech company, identifying key factors that drive turnover and supporting more strategic HR decisions.

**Tools:** SQL (MySQL) · Power BI · GitHub  
**Dataset:** [IBM HR Analytics Attrition Dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) — 1,470 employees · 35 variables

---

## Business Questions

1. What is the overall attrition rate?
2. Which departments and roles have the highest turnover?
3. Do lower-paid employees leave more often?
4. How does job satisfaction relate to attrition?
5. Which age groups and tenure ranges are most at risk?
6. What is the profile of a high-risk employee?

---

## Query 1 — Overview

```sql
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data;
```

**Result:**

| total_employees | employees_left | attrition_rate_pct |
|---|---|---|
| 1,470 | 237 | 16.12% |

---

## Query 2 — Attrition by Department

```sql
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data
GROUP BY Department ORDER BY attrition_rate_pct DESC;
```

**Result:**

| Department | total_employees | left_company | attrition_rate_pct |
|---|---|---|---|
| Sales | 446 | 92 | 20.63% |
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 961 | 133 | 13.84% |

> **Sales** has the highest attrition at 20.63%, nearly 7 points above R&D.

---

## Query 3 — Attrition by Job Role

```sql
SELECT
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data
GROUP BY JobRole ORDER BY attrition_rate_pct DESC;
```

**Result:**

| JobRole | total_employees | left_company | attrition_rate_pct |
|---|---|---|---|
| Sales Representative | 83 | 33 | 39.76% |
| Laboratory Technician | 259 | 62 | 23.94% |
| Human Resources | 52 | 12 | 23.08% |
| Research Scientist | 292 | 47 | 16.10% |
| Sales Executive | 326 | 57 | 17.48% |
| Manufacturing Director | 145 | 10 | 6.90% |
| Manager | 102 | 5 | 4.90% |
| Research Director | 80 | 2 | 2.50% |

> **Sales Representatives** have a 39.76% attrition rate — nearly 1 in every 2.5 employees leaves.

---

## Query 4 — Salary vs Attrition

```sql
SELECT
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income,
    ROUND(AVG(PercentSalaryHike), 2) AS avg_salary_hike_pct
FROM hr_data GROUP BY Attrition;
```

**Result:**

| Attrition | avg_monthly_income | avg_salary_hike_pct |
|---|---|---|
| No | $6,832.74 | 15.23% |
| Yes | $4,787.09 | 14.84% |

> Employees who left earned **$2,045 less per month** on average than those who stayed.

---

## Query 5 — Job Satisfaction vs Attrition

```sql
SELECT
    JobSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data
GROUP BY JobSatisfaction ORDER BY JobSatisfaction;
```

**Result:**

| JobSatisfaction (1=Low, 4=High) | total_employees | left_company | attrition_rate_pct |
|---|---|---|---|
| 1 | 289 | 66 | 22.84% |
| 2 | 280 | 46 | 16.43% |
| 3 | 442 | 60 | 13.57% |
| 4 | 459 | 65 | 14.16% |

> Employees with the **lowest satisfaction score** leave 61% more often than highly satisfied ones.

---

## Query 6 — Attrition by Age Group

```sql
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25 - 34'
        WHEN Age BETWEEN 35 AND 44 THEN '35 - 44'
        WHEN Age BETWEEN 45 AND 54 THEN '45 - 54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_employees,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data GROUP BY age_group ORDER BY attrition_rate_pct DESC;
```

**Result:**

| age_group | total_employees | attrition_rate_pct |
|---|---|---|
| Under 25 | 94 | 37.23% |
| 25 - 34 | 513 | 20.27% |
| 35 - 44 | 505 | 12.28% |
| 45 - 54 | 278 | 9.35% |
| 55+ | 80 | 8.75% |

> **Young employees (under 25)** leave at 4x the rate of those over 55. Early career retention is a critical challenge.

---

## Query 7 — Attrition by Tenure

```sql
SELECT
    CASE
        WHEN YearsAtCompany <= 1  THEN '0 - 1 year'
        WHEN YearsAtCompany <= 3  THEN '2 - 3 years'
        WHEN YearsAtCompany <= 5  THEN '4 - 5 years'
        WHEN YearsAtCompany <= 10 THEN '6 - 10 years'
        ELSE 'Over 10 years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data GROUP BY tenure_group ORDER BY attrition_rate_pct DESC;
```

**Result:**

| tenure_group | total_employees | attrition_rate_pct |
|---|---|---|
| 0 - 1 year | 197 | 31.47% |
| 2 - 3 years | 213 | 20.19% |
| 4 - 5 years | 186 | 17.20% |
| 6 - 10 years | 368 | 12.50% |
| Over 10 years | 506 | 8.10% |

> **1 in 3 employees** leaves within their first year. Onboarding and early engagement are critical.

---

## Query 8 — High-Risk Employee Profile

```sql
SELECT
    COUNT(*) AS high_risk_employees,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_data), 2) AS pct_of_workforce
FROM hr_data
WHERE JobSatisfaction <= 2
  AND WorkLifeBalance <= 2
  AND MonthlyIncome < (SELECT AVG(MonthlyIncome) FROM hr_data);
```

**Result:**

| high_risk_employees | pct_of_workforce |
|---|---|
| 83 | 5.65% |

> **83 employees (5.65%)** match the high-risk profile. Proactively engaging this group could significantly reduce attrition costs.

---

## Key Takeaways

- Overall attrition rate is **16.12%** — 237 employees left
- **Sales Representatives** have the highest turnover at 39.76%
- Employees who left earned **$2,045/month less** than those who stayed
- **Low job satisfaction** increases attrition by 61%
- **1 in 3 employees** leaves within their first year
- **5.65% of the workforce** fits the high-risk profile and needs urgent attention

---

## Contact

**Caio Breder Bernardo-de-Lima**  
[LinkedIn](https://www.linkedin.com/in/caio-bernardo-de-lima-6a4010240/?skipRedirect=true) | [GitHub](https://github.com/CaioBreder)
