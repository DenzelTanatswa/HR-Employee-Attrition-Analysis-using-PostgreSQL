SELECT
educationfield,
    COUNT(*) AS employees,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
	ROUND(
100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
/COUNT(*),
2
	) AS attrition_rate
FROM employees
GROUP BY educationfield
ORDER BY attrition_rate DESC;