CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100)
);

INSERT INTO
    departments(department_name)
VALUES
    ('Development Department'),
    ('Management Department'),
    ('Creative Department'),
    ('Sales and Marketing Department');

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL
);

INSERT INTO
    employees (employee_name)
VALUES
    ('Thomas Anderson'),
    ('Michael Johnson'),
    ('Elliott Smith'),
    ('James Brown'),
    ('Steven Davis'),
    ('Anna Walker'),
    ('Anna Harris'),
    ('Anna Thompson'),
    ('Anna Martinez'),
    ('Jermaine White'),
    ('Terence Thompson'),
    ('Mabel Lewis'),
    ('Mary Robinson'),
    ('Yoshie Clark'),
    ('David Lewis'),
    ('Robert Hall'),
    ('Stanley Allen'),
    ('James Young'),
    ('Patty King'),
    ('Jackson Wright'),
    ('Frank Scott'),
    ('William Green'),
    ('Earl Adams'),
    ('Sylvia Baker'),
    ('Kathleen Nelson'),
    ('Dallas Carter'),
    ('Tamera Brooks'),
    ('Andrey Kim'),
    ('Andrey Lee'),
    ('Andrey Chen'),
    ('Andrey Patel'),
    ('Andrey Zhang'),
    ('Andrey Thomas'),
    ('Leticia Gomez'),
    ('Christopher Williams'),
    ('Olive Moore'),
    ('Kenneth Taylor'),
    ('William Harris'),
    ('Richard Lee'),
    ('Bettye Turner'),
    ('Frida Mitchell'),
    ('Rocky Robinson'),
    ('Veronica Hill'),
    ('Michael Lewis'),
    ('Joanne Sanders'),
    ('Thomas Edwards'),
    ('Angelina Kim'),
    ('Albert Cruz'),
    ('Alice Reed'),
    ('Shirley Cook'),
    ('Derrick Bell'),
    ('Pauline Rivera'),
    ('John Phillips'),
    ('Philip Campbell'),
    ('Debra Parker'),
    ('Amy Torres'),
    ('Karl Jenkins'),
    ('Christine Wood'),
    ('James Morris'),
    ('Sadie Powell'),
    ('Gerald Long'),
    ('Frederick Ross'),
    ('Abbey Patterson'),
    ('Michael Cooper'),
    ('Bryan Ward'),
    ('Anita Flores'),
    ('Ernest Price'),
    ('Mary Sanchez'),
    ('Marion Diaz'),
    ('Carey Woodson');

CREATE TABLE salary (
    id SERIAL PRIMARY KEY,
    monthly_salary INT NOT NULL
);

INSERT INTO
    salary (monthly_salary)
VALUES
    (1000),
    (1100),
    (1200),
    (1300),
    (1400),
    (1500),
    (1600),
    (1700),
    (1800),
    (1900),
    (2000),
    (2100),
    (2200),
    (2300),
    (2400),
    (2500),
    (5000);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(30) UNIQUE NOT NULL
);

INSERT INTO
    roles (role_name)
VALUES
    ('Junior Python developer'),
    ('Middle Python developer'),
    ('Senior Python developer'),
    ('Junior Java developer'),
    ('Middle Java developer'),
    ('Senior Java developer'),
    ('Junior JavaScript developer'),
    ('Middle JavaScript developer'),
    ('Senior JavaScript developer'),
    ('Junior Manual QA engineer'),
    ('Senior Manual QA engineer'),
    ('Project Manager'),
    ('Designer'),
    ('HR'),
    ('CEO'),
    ('Sales manager'),
    ('Junior Automation QA engineer'),
    ('Middle Automation QA engineer'),
    ('Senior Automation QA engineer');

CREATE TABLE employee_salary (
    id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL UNIQUE,
    salary_id INT NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (salary_id) REFERENCES salary(id)
);

INSERT INTO
    employee_salary (employee_id, salary_id)
VALUES
    (1, 1),
    (2, 2),
    (3, 17),
    (4, 4),
    (5, 12),
    (6, 6),
    (7, 7),
    (8, 8),
    (9, 9),
    (10, 17),
    (11, 11),
    (12, 12),
    (13, 13),
    (14, 7),
    (15, 17),
    (16, 15),
    (17, 15),
    (18, 13),
    (19, 12),
    (20, 11),
    (21, 16),
    (22, 9),
    (23, 8),
    (24, 7),
    (25, 6),
    (26, 5),
    (27, 4),
    (28, 3),
    (29, 1),
    (30, 16),
    (31, 1),
    (32, 2),
    (33, 14),
    (34, 4),
    (35, 5),
    (36, 6),
    (37, 7),
    (38, 8),
    (39, 9),
    (40, 10);

CREATE TABLE roles_employee (
    id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL,
    role_id INT NOT NULL,
    department_id INT NOT NULL,
    UNIQUE(employee_id, role_id, department_id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (role_id) REFERENCES roles(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

INSERT INTO
    roles_employee (employee_id, role_id, department_id)
VALUES
    (2, 7, 1),
    (20, 4, 1),
    (3, 9, 1),
    (5, 18, 1),
    (23, 16, 4),
    (11, 2, 1),
    (10, 9, 1),
    (22, 13, 3),
    (21, 3, 1),
    (34, 14, 2),
    (6, 7, 1),
    (40, 5, 1),
    (47, 18, 1),
    (53, 2, 1),
    (33, 3, 1),
    (38, 4, 1),
    (15, 15, 2),
    (66, 4, 1),
    (31, 8, 1),
    (51, 1, 1),
    (52, 16, 4),
    (27, 5, 1),
    (29, 10, 1),
    (26, 11, 1),
    (67, 13, 3),
    (69, 9, 1),
    (14, 14, 2),
    (28, 13, 3),
    (36, 10, 1),
    (35, 2, 1),
    (63, 7, 1),
    (17, 11, 1),
    (19, 8, 1),
    (1, 12, 1),
    (49, 2, 1),
    (59, 13, 3),
    (18, 5, 1),
    (13, 12, 1),
    (64, 7, 1),
    (12, 4, 1),
    (30, 16, 4);

CREATE TABLE pets (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    pet_data jsonb NOT NULL
);

INSERT INTO
    pets (employee_id, pet_data)
VALUES
    (
        1,
        '{
                                               "type": "собака",
                                               "breed": "Лабрадор",
                                               "age": 5,
                                               "nickname": "Бетти",
                                               "weight": 25.50,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234567",
                                                   "email": "ivan@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": true,
                                                 "last_checkup": "2023-09-01"
                                               }
                                             }'
    ),
    (
        2,
        '{
                                               "type": "кот",
                                               "breed": "Сиамский",
                                               "age": 3,
                                               "nickname": "Мурзик",
                                               "weight": 4.00,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234568",
                                                   "email": "anastasia@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": false,
                                                 "last_checkup": "2024-01-15"
                                               }
                                             }'
    ),
    (
        3,
        '{
                                               "type": "собака",
                                               "breed": "Бульдог",
                                               "age": 4,
                                               "nickname": "Рекс",
                                               "weight": 30.00,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234569",
                                                   "email": "petr@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": true,
                                                 "last_checkup": "2023-08-20"
                                               }
                                             }'
    ),
    (
        4,
        '{
                                               "type": "птица",
                                               "breed": "Попугай",
                                               "age": 2,
                                               "nickname": "Петя",
                                               "weight": 1.20,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234570",
                                                   "email": "maria@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": true,
                                                 "last_checkup": "2024-02-10"
                                               }
                                             }'
    ),
    (
        5,
        '{
                                               "type": "кот",
                                               "breed": "Британец",
                                               "age": 6,
                                               "nickname": "Снежок",
                                               "weight": 5.50,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234571",
                                                   "email": "sergey@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": false,
                                                 "last_checkup": "2024-03-15"
                                               }
                                             }'
    ),
    (
        8,
        '{
                                               "type": "собака",
                                               "breed": "Хаски",
                                               "age": 2,
                                               "nickname": "Луна",
                                               "weight": 22.00,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234567",
                                                   "email": "ivan@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": true,
                                                 "last_checkup": "2023-11-01"
                                               }
                                             }'
    ),
    (
        9,
        '{
                                               "type": "кот",
                                               "breed": "Персидский",
                                               "age": 7,
                                               "nickname": "Гарфилд",
                                               "weight": 6.00,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234568",
                                                   "email": "anastasia@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": false,
                                                 "last_checkup": "2024-01-15"
                                               }
                                             }'
    ),
    (
        10,
        '{
                                               "type": "птица",
                                               "breed": "Канарейка",
                                               "age": 1,
                                               "nickname": "Соня",
                                               "weight": 0.50,
                                               "owner": {
                                                 "contact": {
                                                   "phone": "+79991234569",
                                                   "email": "petr@example.com"
                                                 }
                                               },
                                               "medical_info": {
                                                 "vaccinated": true,
                                                 "last_checkup": "2024-05-20"
                                               }
                                             }'
    );

CREATE TABLE children (
    id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(id) UNIQUE,
    child_data JSON NOT NULL
);

INSERT INTO
    children (id, employee_id, child_data)
VALUES
    (
        1,
        1,
        '[{"name":"Alice","gender":"Female","age":7},{"name":"Aaron","gender":"Male","age":5}]'
    ),
    (
        2,
        2,
        '[{"name":"Bob","gender":"Male","age":5},{"name":"Bella","gender":"Female","age":3}]'
    ),
    (
        3,
        3,
        '[{"name":"Charlie","gender":"Male","age":8},{"name":"Catherine","gender":"Female","age":6},{"name":"Cody","gender":"Male","age":4}]'
    ),
    (
        4,
        4,
        '[{"name":"Daisy","gender":"Female","age":2}]'
    ),
    (
        5,
        5,
        '[{"name":"Eve","gender":"Female","age":6}]'
    ),
    (
        6,
        6,
        '[{"name":"Frank","gender":"Male","age":4},{"name":"Fiona","gender":"Female","age":3}]'
    ),
    (
        7,
        7,
        '[{"name":"Grace","gender":"Female","age":3}]'
    ),
    (
        8,
        8,
        '[{"name":"Hank","gender":"Male","age":9},{"name":"Helena","gender":"Female","age":1}]'
    ),
    (
        9,
        9,
        '[{"name":"Ivy","gender":"Female","age":1}]'
    ),
    (
        10,
        10,
        '[{"name":"Jack","gender":"Male","age":10},{"name":"Jade","gender":"Female","age":7},{"name":"James","gender":"Male","age":4}]'
    ),
    (
        11,
        11,
        '[{"name":"Kathy","gender":"Female","age":2}]'
    ),
    (
        12,
        12,
        '[{"name":"Liam","gender":"Male","age":5},{"name":"Lara","gender":"Female","age":3}]'
    ),
    (
        13,
        13,
        '[{"name":"Mark","gender":"Male","age":6},{"name":"Mia","gender":"Female","age":1}]'
    ),
    (
        14,
        14,
        '[{"name":"Nina","gender":"Female","age":2}]'
    ),
    (
        15,
        15,
        '[{"name":"Oscar","gender":"Male","age":4}]'
    );

-- Создание таблицы для хобби сотрудников с колонкой JSON
CREATE TABLE hobbies (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    hobby_data JSON NOT NULL
);

-- Вставка примерных записей в таблицу хобби с горными лыжами и сноубордом
INSERT INTO
    hobbies (employee_id, hobby_data)
VALUES
    (
        1,
        '{"hobby": "Чтение", "achievements": "Прочитано 100 книг", "years": 10}'
    ),
    (
        2,
        '{"hobby": "Чтение", "achievements": "Автор рецензий", "years": 5}'
    ),
    (
        3,
        '{"hobby": "Фотография", "achievements": "Выставка работ", "years": 5}'
    ),
    (
        4,
        '{"hobby": "Путешествия", "achievements": "Посетил 30 стран", "years": 8}'
    ),
    (
        5,
        '{"hobby": "Горные лыжи", "achievements": "Покатушки на курорте", "years": 3}'
    ),
    (
        6,
        '{"hobby": "Сноуборд", "achievements": "Участие в соревнованиях", "years": 4}'
    ),
    (
        7,
        '{"hobby": "Горные лыжи", "achievements": "Быстрее всех на склоне", "years": 5}'
    ),
    (
        8,
        '{"hobby": "Сноуборд", "achievements": "Сломал три доски и ни одной кости", "years": 2}'
    ),
    (
        9,
        '{"hobby": "Чтение", "achievements": "Член книжного клуба", "years": 3}'
    ),
    (
        10,
        '{"hobby": "Йога", "achievements": "Сертификат инструктора", "years": 3}'
    ),
    (
        11,
        '{"hobby": "Йога", "achievements": "Автор собственных асан", "years": 1}'
    ),
    (
        12,
        '{"hobby": "Кино", "achievements": "Посещение всех фестивалей", "years": 5}'
    ),
    (
        13,
        '{"hobby": "Сноуборд", "achievements": "Умею перекантовываться", "years": 1}'
    ),
    (
        14,
        '{"hobby": "Волонтерство", "achievements": "Сотни часов волонтерской работы", "years": 5}'
    ),
    (
        15,
        '{"hobby": "Бег", "achievements": "Финиш на  пяти марафонах", "years": 4}'
    ),
    (
        16,
        '{"hobby": "Литература", "achievements": "Опубликованные статьи", "years": 3}'
    ),
    (
        17,
        '{"hobby": "Танцы", "achievements": "Выступления на конкурсах", "years": 6}'
    ),
    (
        18,
        '{"hobby": "Плавание", "achievements": "Мастер спорта", "years": 4}'
    ),
    (
        19,
        '{"hobby": "Кампинг", "achievements": "Путешествия по всем национальным паркам", "years": 5}'
    ),
    (
        20,
        '{"hobby": "Горные лыжи", "achievements": "Профи на склоне. Фрирайд катание", "years": 4}'
    ),
    (
        21,
        '{"hobby": "Сноуборд", "achievements": "Фрирайд катание", "years": 3}'
    ),
    (
        22,
        '{"hobby": "Кулинария", "achievements": "Изучение 10 кухонь мира", "years": 4}'
    ),
    (
        23,
        '{"hobby": "Забота о домашних животных", "achievements": "Спасение животных", "years": 3}'
    ),
    (
        24,
        '{"hobby": "Игра на гитаре", "achievements": "Автор песен", "years": 15}'
    ),
    (
        25,
        '{"hobby": "Сделай сам", "achievements": "Создание мебели", "years": 4}'
    ),
    (
        26,
        '{"hobby": "Серфинг", "achievements": "Участие в соревнованиях", "years": 2}'
    ),
    (
        27,
        '{"hobby": "Путешествия на велосипеде", "achievements": "Долгие поездки по Европе", "years": 3}'
    ),
    (
        28,
        '{"hobby": "Стрельба из лука", "achievements": "Победа в турнире", "years": 4}'
    ),
    (
        29,
        '{"hobby": "Трекинг", "achievements": "Покоренные вершины", "years": 5}'
    ),
    (
        30,
        '{"hobby": "Волонтерство", "achievements": "Помощь приютам", "years": 6}'
    );

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(20),
    created_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO
    users (name, email, password, created_on)
VALUES
    (
        'Alice Smith',
        'alice@example.com',
        'password123',
        '2024-07-15 20:56:00'
    ),
    (
        'Bob Johnson',
        'bob@example.com',
        'securepass456',
        '2024-07-17 21:36:20'
    ),
    (
        'Charlie Brown',
        NULL,
        'mysecretpass',
        '2024-07-19 21:00:31'
    ),
    (
        'David Lee',
        'david@example.com',
        'davidpass789',
        '2024-08-05 08:17:43'
    ),
    (
        'Eve Davis',
        'eve@example.com',
        'evestrongpass',
        '2024-07-14 23:45:43'
    ),
    (
        'Frank White',
        'frank@example.com',
        'franklypass123',
        '2024-07-18 02:53:33'
    ),
    (
        'Grace Turner',
        'grace@example.com',
        'gracepass321',
        '2024-08-12 23:37:19'
    ),
    (
        'Harry Brown',
        'harry@example.com',
        'harrypotter1',
        '2024-07-31 07:02:51'
    ),
    (
        'Ivy Green',
        'ivy@example.com',
        'greenivy567',
        '2024-08-03 05:26:30'
    ),
    (
        'Jack Black',
        'jack@example.com',
        'jackblack999',
        '2024-07-17 03:19:22'
    ),
    (
        'Kelly King',
        NULL,
        'kellyk123',
        '2024-07-30 11:37:24'
    ),
    (
        'Leo Lion',
        'leo@example.com',
        'leothelion678',
        '2024-08-08 06:17:41'
    ),
    (
        'Mary Rose',
        'mary@example.com',
        'maryrosepass',
        '2024-07-29 18:48:28'
    ),
    (
        'Nick Parker',
        'nick@example.com',
        'nickpass321',
        '2024-07-27 15:24:29'
    ),
    (
        'Olivia Wood',
        'olivia@example.com',
        'olivia456pass',
        '2024-07-28 05:42:03'
    ),
    (
        'Paul Martin',
        'paul@example.com',
        'paulpaul99',
        '2024-08-11 03:09:38'
    ),
    (
        'Quinn Ping',
        'quinn@example.com',
        'quinnpass112',
        '2024-08-05 03:49:07'
    ),
    (
        'Rose Taylor',
        'rose@example.com',
        'password123',
        '2024-08-05 18:17:05'
    ),
    (
        'Sam Smith',
        'sam@example.com',
        'samwise678',
        '2024-08-11 00:40:12'
    ),
    (
        'Tina Turner',
        'tina@example.com',
        'tinaturner4',
        '2024-08-11 02:21:47'
    );

CREATE TABLE bonus_salary (
    id SERIAL PRIMARY KEY,
    monthly_salary INT NOT NULL
);

INSERT INTO
    bonus_salary (monthly_salary)
VALUES
    (100),
    (110),
    (1200),
    (130),
    (280),
    (1500),
    (300);

CREATE TABLE car_types (
    car_id SERIAL PRIMARY KEY,
    car_name VARCHAR(100)
);

CREATE TABLE car_colors (
    color_id SERIAL PRIMARY KEY,
    color_name VARCHAR(100)
);

INSERT INTO
    car_types (car_name)
VALUES
    ('Toyota Camry'),
    ('Honda Accord'),
    ('Ford Mustang'),
    ('Audi Q7'),
    ('BMW X5');

INSERT INTO
    car_colors (color_name)
VALUES
    ('Red'),
    ('Green'),
    ('Black'),
    ('Blue'),
    ('White');