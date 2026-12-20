# Second Highest Salary

## Problem

Given the `Employee` table, write a query that returns the second-highest **distinct** salary. If there is no second-highest salary, return `NULL`.

### Table: `Employee`

| Column | Type | Description |
|---|---|---|
| `id` | `INTEGER` | Unique employee identifier |
| `salary` | `INTEGER` | Employee salary; may contain duplicates |

### Example 1

Input:

| id | salary |
|---:|---:|
| 1 | 100 |
| 2 | 200 |
| 3 | 300 |

Output:

| SecondHighestSalary |
|---:|
| 200 |

Explanation: The distinct salaries in descending order are `300`, `200`, `100`.

### Example 2

Input:

| id | salary |
|---:|---:|
| 1 | 100 |

Output:

| SecondHighestSalary |
|---|
| `NULL` |

### Example 3

Input:

| id | salary |
|---:|---:|
| 1 | 100 |
| 2 | 100 |
| 3 | 90 |

Output:

| SecondHighestSalary |
|---:|
| 90 |

Explanation: Duplicate salary values count only once when finding the second-highest salary.

## Your solution

Write your query in a file named `solution.sql` in this folder. Make sure it returns exactly one row and the result column is named `SecondHighestSalary`.

## Think about

- How will you ignore duplicate salary values?
- What should happen when fewer than two distinct salaries exist?
- Can you solve it using more than one SQL approach?
