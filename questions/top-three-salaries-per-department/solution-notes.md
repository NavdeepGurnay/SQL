# Solution notes (PostgreSQL)

## Review of my query

**Rating: 7/10.** The core idea is right: `DENSE_RANK()` partitioned by department ranks distinct salary amounts separately for each department, preserves ties, and `salary_rank <= 3` handles departments with fewer than three distinct salaries.

Two fixes are needed:

- Include `name` in the `Ranked` CTE; otherwise `r.name` is unavailable outside it.
- Use `r.salary DESC` in the final `ORDER BY` to display the highest salaries first. Output ordering does not affect ranking or which rows qualify.

```sql
WITH Ranked AS (
    SELECT
        id,
        name,
        departmentId,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employee
)
SELECT
    d.name AS Department,
    r.name AS Employee,
    r.salary AS Salary
FROM Ranked AS r
JOIN Department AS d ON r.departmentId = d.id
WHERE r.salary_rank <= 3
ORDER BY d.id, r.salary DESC, r.name;
```

`LEFT JOIN` is also valid if employees with a missing department should remain in the results. With an enforced department foreign key, `JOIN` is sufficient.

## Alternative 1: rank distinct salaries, then join back

```sql
WITH SalaryRanks AS (
    SELECT
        departmentId,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS salary_rank
    FROM (SELECT DISTINCT departmentId, salary FROM Employee) AS distinct_salaries
)
SELECT
    d.name AS Department,
    e.name AS Employee,
    e.salary AS Salary
FROM SalaryRanks AS sr
JOIN Employee AS e
  ON e.departmentId = sr.departmentId
 AND e.salary = sr.salary
JOIN Department AS d ON d.id = e.departmentId
WHERE sr.salary_rank <= 3
ORDER BY d.id, e.salary DESC, e.name;
```

This makes the distinct salary ranking explicit, then returns every employee tied at a qualifying salary. The direct `DENSE_RANK()` query is usually simpler.

## Alternative 2: correlated count of higher distinct salaries

```sql
SELECT
    d.name AS Department,
    e.name AS Employee,
    e.salary AS Salary
FROM Employee AS e
JOIN Department AS d ON d.id = e.departmentId
WHERE (
    SELECT COUNT(DISTINCT higher.salary)
    FROM Employee AS higher
    WHERE higher.departmentId = e.departmentId
      AND higher.salary > e.salary
) < 3
ORDER BY d.id, e.salary DESC, e.name;
```

An employee qualifies when fewer than three distinct salaries in their department are higher. Ties qualify together. This is more verbose and may do more repeated work than the window-function approach.

## Complexity notes

Window ranking generally requires sorting salaries within departments; the exact time and memory use depend on data size, indexes, and PostgreSQL's query plan. The correlated-count alternative may repeat work for employees. Check a real plan with `EXPLAIN (ANALYZE, BUFFERS)` before making performance claims.

## Naming note

The prompt schema uses `id` and `departmentId`; adapt identifiers if your actual tables use names such as `employee_id` or `department_id`.
