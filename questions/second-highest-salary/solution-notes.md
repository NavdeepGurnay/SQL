# Solution notes (PostgreSQL)

## Window function: `DENSE_RANK`

In `solutions.sql`, salaries are ranked from highest to lowest. Equal salaries share a rank, so rank `2` is the second-highest distinct salary. The scalar subquery returns `NULL` when rank `2` does not exist, while the outer `SELECT` still returns one row.

`DENSE_RANK()` returns the same salary for every row tied at rank 2, so this scalar subquery has at most one distinct value.

## Alternative: `MAX` below the maximum

```sql
SELECT MAX(salary) AS "SecondHighestSalary"
FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);
```

The inner `MAX` finds the top salary. The outer `MAX` finds the largest salary below it. If no lower salary exists, aggregate `MAX` returns `NULL`. Duplicate salaries do not affect the result.

## Alternative: `DISTINCT` with `OFFSET`

```sql
SELECT (
    SELECT DISTINCT salary
    FROM Employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
) AS "SecondHighestSalary";
```

`DISTINCT` removes duplicate salaries; `OFFSET 1` skips the highest. A scalar subquery with no result becomes `NULL`. PostgreSQL supports `LIMIT` and `OFFSET`.

## Complexity

All three approaches may need to inspect and sort or aggregate the salary values. Exact time and memory use depend on table size, indexes, and PostgreSQL's query plan; avoid assigning a fixed Big-O without those assumptions.

## Assumption

These queries treat `NULL` salaries as non-salaries. PostgreSQL's descending order places `NULL` first by default, which can affect the `DENSE_RANK()` approach if `salary` is nullable. If it is nullable, filter `WHERE salary IS NOT NULL` before ranking.
