# Top Three Salaries per Department

## Problem

Given the `Employee` and `Department` tables, write a PostgreSQL query that returns employees whose salary is among the top three **distinct salary amounts** in their department.

Return each employee's department name, employee name, and salary. Include ties: if multiple employees share a qualifying salary, return all of them. A department with fewer than three distinct salary amounts should return all its employees.

### Table: `Employee`

| Column | Type | Description |
|---|---|---|
| `id` | `INTEGER` | Unique employee identifier |
| `name` | `TEXT` | Employee name |
| `salary` | `INTEGER` | Employee salary |
| `departmentId` | `INTEGER` | References `Department.id` |

### Table: `Department`

| Column | Type | Description |
|---|---|---|
| `id` | `INTEGER` | Unique department identifier |
| `name` | `TEXT` | Department name |

### Example data

`Department`

| id | name |
|---:|---|
| 1 | Engineering |
| 2 | Sales |

`Employee`

| id | name | salary | departmentId |
|---:|---|---:|---:|
| 1 | Alice | 120000 | 1 |
| 2 | Bob | 110000 | 1 |
| 3 | Carol | 110000 | 1 |
| 4 | Dan | 100000 | 1 |
| 5 | Eve | 90000 | 1 |
| 6 | Frank | 95000 | 2 |
| 7 | Grace | 85000 | 2 |

### Expected result

| Department | Employee | Salary |
|---|---|---:|
| Engineering | Alice | 120000 |
| Engineering | Bob | 110000 |
| Engineering | Carol | 110000 |
| Engineering | Dan | 100000 |
| Sales | Frank | 95000 |
| Sales | Grace | 85000 |

Engineering has four returned employees because its third-highest distinct salary is `100000`; Sales has only two distinct salary amounts, so both employees qualify.

## Your solution

Write your PostgreSQL query in `solution.sql` in this folder. Return columns named `Department`, `Employee`, and `Salary`. Order the result by department, then salary descending, then employee name.

## Think about

- Which ranking function ranks distinct salary amounts while preserving ties?
- Should the ranking be calculated across all employees or separately per department?
- What happens when a department has fewer than three distinct salaries?
