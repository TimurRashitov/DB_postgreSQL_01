--Задание 1. С помощью JOIN выведите список всех граждан и номера их паспортов:

CREATE TABLE
  citizen (id serial PRIMARY KEY, name_citizen varchar(50));

CREATE TABLE
  passport (
    citizen_id int PRIMARY KEY REFERENCES citizen (id),
    number varchar(50) NOT NULL
  );

INSERT INTO citizen (
  name_citizen
) VALUES
('Spider-Man'),
('Wonder Woman'),
('Batman'),
('Iron Man'),
('Black Panther');

INSERT INTO passport (
  citizen_id,
  number
) VALUES
(1, 'A1234567'),
(2, 'B2345678'),
(3, 'C3456789'),
(4, 'D4567890'),
(5, 'E5678901');

SELECT
  citizen.name_citizen,
  passport.number
FROM
  citizen
  JOIN passport ON citizen.id = passport.citizen_id;

-- Задание 2. С помощью JOIN выведите список заказов с указанием имени покупателя:

CREATE TABLE
  customers (
    id serial PRIMARY KEY,
    name_customer varchar(50) NOT NULL
  );

INSERT INTO
  customers (name_customer)
VALUES
  ('Jeff Bezos'),
  ('Sergey Brin'),
  ('Warren Buffett');

CREATE TABLE
  orders (
    id serial PRIMARY KEY,
    name_order varchar(50),
    order_date date NOT NULL,
    customer_id int REFERENCES customers (id)
  );

INSERT INTO
  orders (name_order, order_date, customer_id)
VALUES
  ('Ноутбук Lenovo ThinkPad', '2025-01-10', 3),
  ('Смартфон iPhone 15', '2025-01-15', 1),
  ('Планшет Samsung Galaxy Tab', '2025-02-01', 2),
  ('Наушники Sony WH-1000XM5', '2025-02-05', 1),
  ('Телевизор LG OLED', '2025-02-20', 3),
  ('Игровая приставка PlayStation 5','2025-03-01',2);

SELECT
  orders.*,
  customers.name_customer
FROM
  orders
  JOIN customers ON orders.customer_id = customers.id;

-- Задание 3. С помощью JOIN выведите список студентов и названия курсов, на которые они записаны:

CREATE TABLE
  students (
    id serial PRIMARY KEY,
    first_name varchar(20) NOT NULL,
    last_name varchar(20) NOT NULL
  );

INSERT INTO
  students (first_name, last_name)
VALUES
  ('Иван', 'Петров'),
  ('Анна', 'Сидорова'),
  ('Михаил', 'Кузнецов');

CREATE TABLE
  courses (id int PRIMARY KEY, title varchar(50) NOT NULL);

INSERT INTO
  courses (id, title)
VALUES
  (1, 'Deutsch B2'),
  (2, 'English B1'),
  (3, 'Leben in Deutschland');

CREATE TABLE
  students_courses (
    fk_student_id int REFERENCES students (id) ON DELETE CASCADE,
    fk_course_id int REFERENCES courses (id) ON DELETE CASCADE,
    PRIMARY KEY (fk_student_id, fk_course_id)
  );

INSERT INTO
  students_courses (fk_student_id, fk_course_id)
VALUES
  (1, 1),
  (1, 3),
  (2, 2),
  (2, 3),
  (3, 3);

SELECT
  students.first_name,
  students.last_name,
  courses.title
FROM
  students_courses
  JOIN students ON students.id = students_courses.fk_student_id
  JOIN courses ON courses.id = students_courses.fk_course_id
ORDER BY
  students.id,
  courses.id;    







  
      
