CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  RETURN (
      # Write your MySQL query statement below.
        SELECT x.salary as `getNthHighestSalary(N)`
            FROM ( SELECT id , salary, DENSE_RANK() OVER (ORDER BY salary DESC) as rn FROM Employee) as x
        WHERE CASE WHEN x.rn = N THEN x.salary
                ELSE NULL
                END
  );
END