SELECT
    jobrole,
    ROUND(AVG(monthlyincome),2) AS avg_income
FROM employees
GROUP BY jobrole
ORDER BY avg_income DESC
LIMIT 5;