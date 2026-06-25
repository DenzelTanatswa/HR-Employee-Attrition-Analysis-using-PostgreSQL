WITH department_attrition AS (
    SELECT
        department,
        COUNT(*) AS employees_left
    FROM employees
    WHERE attrition = 'Yes'
    GROUP BY department
)

SELECT *
FROM department_attrition
ORDER BY employees_left DESC;