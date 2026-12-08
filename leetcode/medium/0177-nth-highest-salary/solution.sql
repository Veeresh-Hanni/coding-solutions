CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
SET N = N - 1;
  RETURN (
      # Write your MySQL query statement below.
        -- SELECT MAX(salary) as `getNthHighestSalary(N)`
        --     FROM ( SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) as rn FROM Employee) as x
        -- WHERE x.rn = N 
        SELECT DISTINCT Salary
        FROM Employee
        ORDER BY Salary DESC
        LIMIT 1 OFFSET N
        
  );
END