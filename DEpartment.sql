SELECT department,
       COUNT(*) AS employees_left
FROM employees
WHERE attrition='Yes'
GROUP BY department
ORDER BY employees_left DESC;