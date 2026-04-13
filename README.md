# HR Analytics — IBM Dataset

Exploratory analysis of employee attrition at a tech company, identifying key factors that drive turnover and supporting more strategic HR decisions.

---

## Objective

Understand what drives employees to leave the company by analyzing satisfaction scores, salary, tenure, age, department, and work-life balance — and build a profile of high-risk employees.

---

## Dataset

- **Source:** [IBM HR Analytics Attrition Dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- **Size:** 1,470 employees, 35 variables
- **Type:** Synthetic data created by IBM data scientists

---

## Tools

| Tool | Usage |
|---|---|
| SQL (MySQL) | Data extraction, segmentation and transformation |
| Power BI | Interactive dashboard and data visualization |
| GitHub | Version control and documentation |

---

## Business Questions

1. What is the overall attrition rate?
2. Which departments and roles have the highest turnover?
3. Do lower-paid employees leave more often?
4. How does job satisfaction relate to attrition?
5. Which age groups and tenure ranges are most at risk?
6. Does poor work-life balance drive turnover?
7. What is the profile of a high-risk employee?

---

## Repository Structure

```
hr-analytics/
│
├── queries_project2.sql   # All SQL queries used in the analysis
├── README.md              # Project documentation
└── dashboard/             # Power BI dashboard screenshots
```

---

## Key Insights

> Fill in with the real numbers found in your analysis

- Overall attrition rate: **X%**
- Department with highest turnover: **[Department]** at X%
- Employees who left earned on average **X% less** than those who stayed
- Job satisfaction score of 1 had an attrition rate of **X%** vs X% for score 4
- Employees with **0–1 year** at the company had the highest attrition rate at X%
- **X%** of the workforce fits the high-risk profile (low satisfaction + low income + poor work-life balance)

---

## Dashboard — Power BI

**Page 1 — Overview**
- KPI cards: Total Employees, Attrition Count, Attrition Rate, Avg Monthly Income
- Bar chart: Attrition rate by department

**Page 2 — Salary & Satisfaction**
- Clustered bar: Avg income — stayed vs left
- Bar chart: Attrition rate by job satisfaction score

**Page 3 — Demographics**
- Bar chart: Attrition rate by age group
- Bar chart: Attrition rate by tenure group

**Page 4 — Risk Profile**
- KPI: % of high-risk employees
- Bar chart: Work-life balance vs attrition rate
- Table: Top job roles by attrition rate

---

## How to Reproduce

1. Download the dataset from [Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
2. Import `WA_Fn-UseC_-HR-Employee-Attrition.csv` into MySQL or SQLite as table `hr_data`
3. Run the queries in `queries_project2.sql` in order
4. Import results into Power BI and build the dashboard

---

## Contact

**Caio Breder Bernardo-de-Lima**
[LinkedIn](https://www.linkedin.com/in/caio-bernardo-de-lima-6a4010240/?skipRedirect=true) | [GitHub](https://github.com/CaioBreder)
