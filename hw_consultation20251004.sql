--Задание 3-11.
--Удалаем старую базу данных и пользователя, если они существуют:
DROP DATABASE
  school_db;

--Cоздаем нового пользователя с правами на создание базы данных:
CREATE ROLE
  student1
WITH
  LOGIN PASSWORD 'Student123' CREATEDB;
  /* Можно использовать CREATE USER student1 WITH LOGIN PASSWORD 'Student123' CREATEDB; */

--Создаем новую базу данных с владельцем student1:
CREATE DATABASE
  school_db
WITH
  OWNER = student1 ENCODING = 'UTF8' CONNECTION
LIMIT
  = -1;
  /* Можно использовать CREATE DATABASE school_db OWNER student1;  */

--Убедиться что база данных и пользователь созданы:
SELECT
  datname,
  pg_catalog.pg_get_userbyid (datdba) AS owner
FROM
  pg_database
WHERE
  datname = 'school_db';  

--Дать пользователю student1 все права на базу, сделать это явно:
GRANT
  ALL PRIVILEGES ON DATABASE school_db TO student1; 
/*    GRANT ALL ON SCHEMA public TO student1;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO student1;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO student1;  */  

--Добавляем студентов:
INSERT INTO
  students (student_name, age, hobby)
VALUES
  ('Анна Кузнецова', 19, 'Чтение и рисование'),
  ('Олег Иванов', 21, 'Футбол'),
  ('Мария Петрова', 20, 'Играть на гитаре'),
  ('Алексей Смирнов', 22, 'Путешествия');

 --Вывести список всех студентов:
SELECT
  *
FROM
  students;

 --Выбрать только отдельные столбцы: имена и хобби.
SELECT
  student_name,
  hobby
FROM
  students;

 --Студенты чей возраст меньше 21:
SELECT
  *
FROM
  students
WHERE
  age < 21;

 --Удалям студента по хобби:
DELETE FROM
  students
WHERE
  hobby = 'Путешествия';

 --Изменение возраста студента по имени:
UPDATE
  students
SET
  age = 23
WHERE
  student_name = 'Олег Иванов';    

-----------------------------------------------------------------------------------------------------------------------------------
--Задание 12-15. Прямая связь 2-х таблиц через FOREIGN KEY.  Составьте запрос, который выводит названия товаров и их категорий.
CREATE TABLE
  category (
    id_category serial PRIMARY KEY,
    category_name varchar(100) NOT NULL
  );

CREATE TABLE
  product (
    id_product serial PRIMARY KEY,
    product_name varchar(50) NOT NULL,
    price numeric(10, 2) NOT NULL,
    fk_category_id int REFERENCES category (id_category) ON DELETE CASCADE
  );

  INSERT INTO
  category (category_name)
VALUES
  ('Молочные продукты'),
  ('Хлебобулочные изделия'),
  ('Овощи');

INSERT INTO
  product (product_name, price, fk_category_id)
VALUES
  ('Молоко', 50, 1),
  ('Сметана', 60, 1),
  ('Хлеб', 30, 2),
  ('Картофель', 40, 3);

SELECT
  product.product_name,
  product.price,
  category.category_name
FROM
  product
  JOIN category ON category.id_category = product.fk_category_id;
  
  ---------------------------------------------------------------------------------------------------------------------------
--Задание 16-17. Косвенная связь 3-х таблиц через FOREIGN KEY. Составьте запрос, который выводит имена студентов, названия курсов и имена преподавателей.

CREATE TABLE discipline (
  id_discipline serial PRIMARY KEY,
  discipline_name varchar(50) NOT NULL
);

INSERT INTO
  discipline (discipline_name)
VALUES
  ('Mathematics'),
  ('Physics'),
  ('Computer Science'),
  ('History');

CREATE TABLE
  teacher (
    id_teacher serial PRIMARY KEY,
    teacher_name varchar(50) NOT NULL
  );

INSERT INTO
  teacher (teacher_name)
VALUES
  ('John Smith'),
  ('Emily Johnson'),
  ('Michael Brown'),
  ('Sarah Davis');

CREATE TABLE
  discipline_teacher (
    fk_discipline_id int REFERENCES discipline (id_discipline) ON DELETE CASCADE,
    fk_teacher_id int REFERENCES teacher (id_teacher) ON DELETE CASCADE,
    PRIMARY KEY (fk_discipline_id, fk_teacher_id)
  );

INSERT INTO
  discipline_teacher
VALUES
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 4);

SELECT
  discipline.discipline_name,
  teacher.teacher_name
FROM
  discipline_teacher
  JOIN discipline ON discipline.id_discipline = discipline_teacher.fk_discipline_id
  JOIN teacher ON teacher.id_teacher = discipline_teacher.fk_teacher_id;    

  ---------------------------------------------------------------------------------------------------------------------------
--Задание 18-24. Часть 5-6. Фильтрация и условия. Группировка и агрегирование.

CREATE TABLE
  farmer (
    id serial PRIMARY KEY,
    height int,
    age int,
    name varchar(50) NOT NULL,
    number_of_children int,
    country varchar(30)
  );

INSERT INTO
  farmer (name, height, age, number_of_children, country)
VALUES
  ('Johanes', 180, 47, 5, 'Germany'),
  ('Pierre', 175, 40, 2, 'France'),
  ('Gerard', 184, 60, 4, 'Germany'),
  ('Marek', 168, 51, 0, 'Poland'),
  ('Hans', 177, 30, 1, 'Germany'),
  ('John', 165, 40, 2, 'France'),
  ('Donald', 177, 55, 4, 'Poland'),
  ('Armen', 163, 51, 3, 'Armenia'),
  ('Sebastian', 160, 37, 2, 'Spain'),
  ('Tomas', 190, 32, 3, 'Estonia'),
  ('Georgy', 170, 29, 7, 'Georgia'),
  ('Ann', 177, 35, 7, 'Greece');  

 -- Имя заканчивается на "s":
SELECT
  *
FROM
  farmer
WHERE
  name LIKE '%s';

SELECT
  *
FROM
  farmer
WHERE
  name ILIKE '%S';

 -- Рост 170 - 180:
SELECT
  *
FROM
  farmer
WHERE
  height BETWEEN 170 AND 180;  

 -- Фермеры из Франции и Польши:
SELECT
  *
FROM
  farmer
WHERE
  country IN ('France', 'Poland')
ORDER BY
  country;

 -- сколько записей находится в таблице:
SELECT
  COUNT(*)
FROM
  farmer; 

 -- средний рост фермеров по каждой стране. Результат в виде двух столбцов: страна и средний рост.
SELECT
  country,
  AVG(height)
FROM
  farmer
GROUP BY
  country;     

 -- Cтраны, где количество фермеров не меньше двух:
SELECT
  country,
  COUNT(*) AS count_country
FROM
  farmer
GROUP BY
  country
HAVING
  COUNT(*) >= 2
ORDER BY
  COUNT(*);

  ---------------------------------------------------------------------------------------------------------------------------
--Задание 25. Часть 7. Ограничения и проверки
CREATE TABLE
  product02 (
    id_product serial PRIMARY KEY,
    product_name varchar(50) NOT NULL UNIQUE,
    price numeric(10, 2) NOT NULL CHECK (price > 0)
  );

  INSERT INTO
  product02 (product_name, price)
VALUES
  ('Milch', -1.25);  -- Ошибка, т.к. цена не может быть отрицательной из-за CHECK (price > 0)

  


