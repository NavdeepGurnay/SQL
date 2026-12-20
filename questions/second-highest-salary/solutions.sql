WITH CTE AS (
    SELECT
        salary,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS rn
    FROM Employee
)
SELECT (
    SELECT salary
    FROM CTE
    WHERE rn = 2
) AS SecondHighestSalary;