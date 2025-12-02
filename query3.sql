-- Write your query to select data here
-- Write a query to select employees' first and last names 
-- along with the titles of their current projects. 
-- The results should be ordered in ascending order by the employee's first name.
SELECT
    employee.first_name,
    employee.last_name,
    project.title
FROM
    employee
    JOIN works_on ON employee.id = works_on.eid
    JOIN project ON project.id = works_on.pid
ORDER BY
    employee.first_name ASC