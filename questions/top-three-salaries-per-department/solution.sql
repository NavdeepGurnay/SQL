WITH Ranked AS(
    SELECT 
        id,
        name,
        departmentId,
        salary,
        DENSE_RANK() OVER(PARTITION BY departmentId ORDER BY salary DESC) AS salary_rank
    FROM Employee
)
SELECT 
    d.name AS Department,
    r.name AS Employee,
    r.salary AS Salary
FROM Ranked r
LEFT JOIN Department d ON r.departmentId = d.id
WHERE r.salary_rank <= 3
ORDER BY d.id, r.name , r.salary DESC;