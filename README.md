# HR-Employee-Attrition-Analysis-using-PostgreSQL
Developed an HR analytics solution using PostgreSQL to analyze employee attrition across 1,470 employees. Performed workforce analysis using aggregations, CASE statements, CTEs, and window functions to identify attrition drivers related to compensation, job roles, and departmental performance.
# HR Employee Attrition Analysis using PostgreSQL

## Project Overview

This project analyzes employee attrition data using PostgreSQL to identify factors influencing employee turnover and provide actionable workforce insights.

The analysis focuses on employee demographics, compensation, job roles, departments, overtime, and work-life balance to determine key drivers of attrition.

---

## Business Problem

Employee attrition can significantly impact productivity, recruitment costs, and organizational performance.

The objective of this project is to answer:

- Which departments experience the highest attrition?
- Which job roles have the highest employee turnover?
- Does overtime contribute to attrition?
- Does salary influence employee retention?
- Which employee groups are at greater risk of leaving?

---

## Dataset Information

Source: IBM HR Employee Attrition Dataset

### Dataset Size

- Employees: 1,470
- Columns: 35

### Key Features

- Age
- Attrition
- Department
- JobRole
- Gender
- MonthlyIncome
- Overtime
- EducationField
- WorkLifeBalance
- YearsAtCompany

---

## Technologies Used

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

---

## Database Design

### Table

```sql
employees
```

The dataset was imported into PostgreSQL and stored within a single employee table for workforce analytics.

---

## SQL Skills Demonstrated

### Aggregations

```sql
COUNT()
SUM()
AVG()
MAX()
MIN()
```

### Grouping

```sql
GROUP BY
HAVING
ORDER BY
```

### Conditional Logic

```sql
CASE WHEN
```

### Common Table Expressions (CTEs)

```sql
WITH
```

### Window Functions

```sql
RANK()
ROW_NUMBER()
```

---

## Key Business Questions

### Workforce Overview

- How many employees work for the company?
- What is the attrition rate?

### Attrition Analysis

- Which department has the highest attrition?
- Which job role has the highest attrition?
- How does overtime affect attrition?
- Does income influence employee turnover?

### Compensation Analysis

- Which employees earn the highest salaries?
- What is the average income by employee group?

---

## Key Findings

### Workforce Statistics

| Metric | Value |
|----------|----------|
| Total Employees | 1,470 |
| Employees Left | 237 |
| Attrition Rate | 16.2% |

---

### Attrition Insights

- Research & Development experienced the highest attrition.
- Laboratory Technicians recorded the highest employee turnover.
- Employees who left earned significantly less on average than employees who stayed.
- Average Income (Stayed): 6,832.74
- Average Income (Left): 4,787.09

---

### Business Recommendations

1. Review compensation structures for high-risk employee groups.
2. Investigate causes of turnover among Laboratory Technicians.
3. Improve retention strategies within Research & Development.
4. Conduct employee engagement and satisfaction assessments.
5. Develop targeted retention programs for lower-income employees.

---

## Example SQL Queries

### Attrition Rate

```sql
SELECT
ROUND(
100.0 *
SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
/ COUNT(*),
2
) AS attrition_rate
FROM employees;
```

### Attrition by Department

```sql
SELECT department,
COUNT(*) AS employees_left
FROM employees
WHERE attrition='Yes'
GROUP BY department
ORDER BY employees_left DESC;
```

### Average Income by Attrition Status

```sql
SELECT attrition,
ROUND(AVG(monthlyincome),2) AS avg_income
FROM employees
GROUP BY attrition;
```

---

## Project Outcomes

This project demonstrates practical workforce analytics using SQL and highlights the ability to:

- Analyze HR datasets
- Solve business problems using SQL
- Generate actionable insights
- Apply intermediate SQL techniques
- Present findings in a professional format

---

## Author

BSc Information Technology Graduate

Aspiring Data Analyst | SQL | Power BI | Excel | Python | PostgreSQL
