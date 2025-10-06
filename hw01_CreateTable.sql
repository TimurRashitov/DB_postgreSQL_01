CREATE TABLE
  employees (
    employee_id int PRIMARY KEY,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    phone_number varchar(20),
    hire_date date,
    job_title varchar(50),
    salary decimal(10, 2),
    manager_id int,
    department_id int
  );

-- добавляем данные в таблицу
INSERT INTO
  employees (
    employee_id,
    first_name,
    last_name,
    email,
    phone_number,
    hire_date,
    job_title,
    salary,
    manager_id,
    department_id
  )
VALUES
  (
    1,
    'John',
    'Smith',
    'john.smith@example.com',
    '123-456-7890',
    '2018-01-15',
    'Software Engineer',
    6000.00,
    3,
    1
  ),
  (
    2,
    'Jane',
    'Doe',
    'jane.doe@example.com',
    '987-654-3210',
    '2019-03-22',
    'Project Manager',
    7500.00,
    3,
    2
  ),
  (
    3,
    'Emily',
    'Jones',
    'emily.jones@example.com',
    '555-555-5555',
    '2017-05-30',
    'Director',
    12000.00,
    NULL,
    1
  ),
  (
    4,
    'Michael',
    'Brown',
    'michael.brown@example.com',
    '111-222-3333',
    '2020-07-19',
    'Business Analyst',
    5500.00,
    2,
    3
  ),
  (
    5,
    'Chris',
    'Davis',
    'chris.davis@example.com',
    '444-333-2222',
    '2016-11-10',
    'Data Scientist',
    7000.00,
    2,
    1
  ),
  (
    6,
    'Patricia',
    'Garcia',
    'patricia.garcia@example.com',
    '333-444-5555',
    '2019-09-05',
    'HR Specialist',
    4800.00,
    3,
    2
  ),
  (
    7,
    'Robert',
    'Wilson',
    'robert.wilson@example.com',
    '666-777-8888',
    '2021-04-25',
    'Software Engineer',
    6500.00,
    1,
    1
  ),
  (
    8,
    'Linda',
    'Martinez',
    'linda.martinez@example.com',
    '999-000-1111',
    '2018-06-13',
    'Software Engineer',
    6200.00,
    1,
    3
  ),
  (
    9,
    'Daniel',
    'Taylor',
    'daniel.taylor@example.com',
    '222-333-4444',
    '2015-08-30',
    'Project Manager',
    7800.00,
    2,
    3
  ),
  (
    10,
    'Sophia',
    'Anderson',
    'sophia.anderson@example.com',
    '555-666-7777',
    '2020-02-18',
    'Director',
    12500.00,
    NULL,
    2
  );

-- 1. Вывести все записи из таблицы employees.
SELECT
  *
FROM
  employees;

-- 2. Вывести только имена и фамилии сотрудников из таблицы employees.
SELECT
  first_name,
  last_name
FROM
  employees;

-- 3. Вывести всех сотрудников, работающих в отделе с идентификатором 5.
SELECT
  *
FROM
  employees
WHERE
  department_id = 5;

-- 4. Вывести все уникальные значения должностей сотрудников из таблицы
SELECT
  job_title
FROM
  employees
GROUP BY
  job_title;

-- 5. Вывести сотрудников, чья зарплата превышает 5000.
SELECT
  *
FROM
  employees
WHERE
  salary > 5000;

-- 6. Вывести сотрудников, чья фамилия начинается с буквы 'S'.
SELECT
  *
FROM
  employees
WHERE
  last_name LIKE 'S%';

-- 7. Вывести сотрудников, которые были наняты после 1 января 2020 года.
SELECT
  *
FROM
  employees
WHERE
  hire_date > '2020-01-01';

-- 8. Вывести имена и фамилии сотрудников, объединенные в одно поле через пробел, и их зарплаты.
SELECT
  first_name || ' ' || last_name AS full_name,
  salary
FROM
  employees;

-- 9. Вывести сотрудников, чьи фамилии содержат подстроку 'son'.
SELECT
  *
FROM
  employees
WHERE
  last_name LIKE '%son%';

-- 10. Вывести количество сотрудников в каждом отделе.
SELECT
  department_id,
  COUNT(*) AS count_emp_in_dep
FROM
  employees
GROUP BY
  department_id;

-- 11. Вывести среднюю зарплату по каждому отделу.
SELECT
  department_id,
  AVG(salary) AS average_salary
FROM
  employees
GROUP BY
  department_id;  

-- 12. Вывести минимальную и максимальную зарплаты сотрудников.
SELECT
  MIN(salary) AS min_salary,
  MAX(salary) AS max_salary
FROM
  employees;  

-- 13. Вывести сотрудников, чьи зарплаты находятся в диапазоне от 4000 до 6000.
SELECT
  *
FROM
  employees
WHERE
  salary BETWEEN 4000 AND 6000
ORDER BY
  salary ASC;

-- 14. Вывести отделы и сумму зарплат всех сотрудников в каждом отделе.
SELECT
  department_id,
  SUM(salary) AS sum_all_emp_in_dep
FROM
  employees
GROUP BY
  department_id;  

 -- 15. Вывести сотрудников, у которых нет менеджера (manager_id IS NULL).
SELECT
  *
FROM
  employees
WHERE
  manager_id IS NULL;

 -- 16. Вывести фамилии сотрудников в порядке возрастания.
SELECT
  last_name
FROM
  employees
ORDER BY
  last_name ASC;

 -- 17. Вывести 10 сотрудников с наибольшими зарплатами.
SELECT
  *
FROM
  employees
ORDER BY
  salary DESC
LIMIT
  10;

-- 18. Вывести сотрудников, нанятых в 2019 году.
SELECT
  *
FROM
  employees
WHERE
  EXTRACT(
    YEAR
    FROM
      hire_date
  ) = 2019;

-- 19. Вывести количество сотрудников с каждой должностью.
SELECT
  job_title,
  COUNT(*) AS count_employees
FROM
  employees
GROUP BY
  job_title;     

-- 20. Вывести всех менеджеров (manager_id IS NOT NULL) и их подчиненных.
SELECT
  manager_id,
  COUNT(*) AS subordinate_count
FROM
  employees
WHERE
  manager_id IS NOT NULL
GROUP BY
  manager_id;     

-- 21. Вывести имена и фамилии сотрудников, а также идентификатор их отдела, включая отдел с идентификатором 10
SELECT
  first_name,
  last_name,
  employee_id
FROM
  employees;    

-- 22. Вывести названия должностей и количество сотрудников на каждой должности, только если их количество больше 5.
SELECT
  job_title,
  COUNT(*) AS count_empl
FROM
  employees
GROUP BY
  job_title
HAVING
  COUNT(*) >= 3;  

-- 23. Вывести среднюю зарплату сотрудников, работающих под руководством менеджера с идентификатором 3.
SELECT
  AVG(salary) AS avg_salary_id_3
FROM
  employees
WHERE
  manager_id = 3;  

-- 24. Вывести названия должностей и средние зарплаты сотрудников на каждой должности.
SELECT
  job_title,
  AVG(salary) AS avg_of_job_tittle
FROM
  employees
GROUP BY
  job_title;  

-- 25. Вывести сотрудников, которые работают в отделах с идентификаторами 1, 3 и 5.
SELECT
  *
FROM
  employees
WHERE
  department_id IN (1, 3, 5)
ORDER BY
  department_id;






