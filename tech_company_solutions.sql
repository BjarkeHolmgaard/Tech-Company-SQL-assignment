-- SINGLE TABLE

-- Prerequisite: Jeg ville gerne have et overblik over data

SELECT * FROM employees;

SELECT * FROM departments;

-- Opgave 1: Vi finder employee Martin

SELECT * FROM employees
WHERE employee_name = 'MARTIN';

-- Opgave 2: Vi finder employees med højere løn end 1500

SELECT * FROM employees
WHERE salary > 1500;

-- Opgave 3: Vi finder navne på employees med jobtitel SALESMAN og højere løn end 1300

SELECT employee_name
FROM employees
WHERE job_title = 'SALESMAN'
  AND salary > 1300;

-- Opgave 4: Vi finder navne på employees uden jobtitel SALESMAN

SELECT employee_name
FROM employees
WHERE job_title <> 'SALESMAN';

-- Opgave 5: Vi finder løn på employee som en ny værdi "salary_after_deduction".

SELECT employee_name, salary * 0.9 AS salary_after_deduction
FROM employees
WHERE job_title = 'CLERK';

-- Opgave 6: Vi finder employees med hire_date Maj 1981.

SELECT employee_name
FROM employees
WHERE hire_date < '1981-05-01';

-- Opgave 7: Vi lister løn faldende order DESC

SELECT * FROM employees
ORDER BY salary DESC;

-- Opgave 8: Vi finder departments sorteret efter office_location (automatisk alfabetisk)

SELECT *
FROM departments
ORDER BY office_location;

-- Opgave 9: Vi finder department hvor kriteriet office_location er NEW YORK

SELECT department_name
FROM departments
WHERE office_location = 'NEW YORK';

-- Opgave 10: Vi finder employees med startbogstav J og slutbogstav S

SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S';

-- Opgave 11: Vi finder igen employees med startbogstav J og slutbogstav S. Denne gang med jobtitel MANAGER

SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S'
  AND job_title = 'MANAGER';

-- Opgave 12: Vi lister hvor mange employees er i hver department, vist som ny værdi "employee_count". KING er uden afdeling hvorfor <null> eksisterer

SELECT department_number,
COUNT(*) AS employee_count
FROM employees
GROUP BY department_number;

-- AGGREGATE FUNCTIONS

-- Opgave 1: Vi laver et lille data-overblik med MIN, MAX, AVG, SUM, ORDER BY og BETWEEN

-- Minimum løn i virksomheden
SELECT MIN(salary) AS minimum_salary
FROM employees;

-- Maksimum løn i virksomheden
SELECT MAX(salary) AS maximum_salary
FROM employees;

-- Gennemsnitsløn for alle ansatte
SELECT AVG(salary) AS average_salary
FROM employees;

-- Total af alle lønninger
SELECT SUM(salary) AS total_salary_cost
FROM employees;

-- Ansatte med løn mellem 1000 og 2000 (BETWEEN)
SELECT employee_name, salary
FROM employees
WHERE salary BETWEEN 1000 AND 2000
ORDER BY salary;

-- De 5 højestlønnede ansatte med DESC order og LIMIT
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

-- Opgave 2: Vi tæller hvor mange ansatte som "antal_ansatte"
SELECT COUNT(*) AS total_employees
FROM employees;

-- Opgave 3: Vi summerer alle lønninger som "total_salary"
SELECT SUM(salary) AS total_salary
FROM employees;

-- Opgave 4: Vi finder gennemsnitslønnen for ansatte i afdeling 20 som "average_salary_dep20"
SELECT AVG(salary) AS average_salary_dep20
FROM employees
WHERE department_number = 20;

-- Opgave 5: Vi finder unikke jobtitler med DISTINCT, så hver titel kun vises en gang
SELECT DISTINCT job_title
FROM employees;

-- Opgave 6: Vi grupperer efter department_number og tæller hvor mange ansatte der er i hver gruppe som "antal_ansatte"
SELECT department_number, COUNT(*) AS antal_ansatte
FROM employees
GROUP BY department_number;

-- Opgave 7: Vi finder højeste løn som "max_salary" pr. afdeling og sorterer resultatet faldende (DESC)
SELECT department_number, MAX(salary) AS max_salary
FROM employees
GROUP BY department_number
ORDER BY max_salary DESC;

-- Opgave 8: Vi lægger salary + commission sammen som "total_salary_plus_commission"
SELECT SUM(salary) + SUM(commission) AS total_salary_plus_commission
FROM employees;

-- JOIN Assignments

-- Opgave 1: Vi laver en INNER JOIN for at kombinere ansatte med deres afdeling.

SELECT *
FROM employees
INNER JOIN departments
    ON employees.department_number = departments.department_number;

-- Opgave 2:
/* Vi fortsætter fra forrige opgave, men vælger nu kun to kolonner: employee_name og department_name
   INNER JOIN forbinder tabellerne via department_number.
   ORDER BY employee_name sorterer resultatet alfabetisk */

SELECT employees.employee_name,
       departments.department_name
FROM employees
INNER JOIN departments
    ON employees.department_number = departments.department_number
ORDER BY employees.employee_name;

-- Opgave 3:
/* Vi laver en LEFT JOIN for at vise alle ansatte.
   Også hvor department_number = NULL. Altså vil KING dukke op */

SELECT employees.employee_name,
       departments.department_name
FROM employees
LEFT JOIN departments
    ON employees.department_number = departments.department_number
ORDER BY employees.employee_name;

-- Opgave 4: "Consider this query and find the missing department":

-- Her mangler OPERATIONS (afdeling 40) fordi INNER JOIN kun viser afdelinger med ansatte.

SELECT departments.department_name, COUNT(employees.employee_number)
FROM employees
JOIN departments
    ON departments.department_number = employees.department_number
GROUP BY department_name;

-- Opgave 5: Lav den forrige query om til et RIGHT JOIN

SELECT departments.department_name,
       COUNT(employees.employee_number) AS antal_ansatte
FROM employees
RIGHT JOIN departments
    ON departments.department_number = employees.department_number
GROUP BY departments.department_name;


-- Opgave 6: "Explain this query"

-- Queryen betyder: Hver medarbejder kobles sammen med den person, der er deres manager.

SELECT *
FROM employees employee
JOIN employees manager
    ON employee.manager_id = manager.employee_number
ORDER BY employee.employee_name;

-- Opgave 7: Vi laver et LEFT JOIN for at vise kun employees og tilhørende managers

SELECT e.employee_name AS employee,
       m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_number
ORDER BY e.employee_name;

-- Opgave 8: Vi tilføjer HAVING til eksisterende query:

SELECT employees.department_number, COUNT(employees.department_number) as number_of_employees
FROM employees
GROUP BY department_number;

-- Resultat:

SELECT employees.department_number,
       COUNT(employees.department_number) AS number_of_employees
FROM employees
GROUP BY department_number
HAVING number_of_employees > 3;

-- Opgave 9: Vi bruger en subquery til at finde alle ansatte hvis løn er højere end gennemsnittet.

SELECT employee_name,
       salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- JOIN TABLE (Many-to-many)

-- Opgave 1: Vi opretter en tabel til ledere

CREATE TABLE leaders (
    leader_id INT PRIMARY KEY,
    leader_name VARCHAR(50)
);

-- Vi indsætter nogle ledere

INSERT INTO leaders (leader_id, leader_name) VALUES
(1, 'KING'),
(2, 'BLAKE'),
(3, 'SCOTT');

-- Opgave 2: Join-tabel der forbinder employees og leaders

CREATE TABLE employees_leaders (
    employee_number INT,
    leader_id INT,
    PRIMARY KEY (employee_number, leader_id),
    FOREIGN KEY (employee_number) REFERENCES employees(employee_number),
    FOREIGN KEY (leader_id) REFERENCES leaders(leader_id)
);

-- Opgave 3: Vi forbinder employees med deres ledere

INSERT INTO employees_leaders (employee_number, leader_id) VALUES
(7369, 2),
(7499, 2),
(7521, 2),
(7566, 1),
(7788, 3),
(7876, 3);

-- Opgave 4: Many-to-many JOIN mellem employees og leaders

SELECT e.employee_name AS employee,
       l.leader_name AS leader
FROM employees e
JOIN employees_leaders el
    ON e.employee_number = el.employee_number
JOIN leaders l
    ON el.leader_id = l.leader_id
ORDER BY e.employee_name;
