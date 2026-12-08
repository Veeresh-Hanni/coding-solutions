CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  RETURN (
      # Write your MySQL query statement below.
        SELECT MAX(x.salary) as `getNthHighestSalary(N)`
            FROM ( SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) as rn FROM Employee) as x
        WHERE x.rn = N 
  );
END