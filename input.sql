-- ПМ.07, вариант 01: Библиотека. Загрузить в базу pm07_v01.
-- Контрольные значения каждой таблицы: COUNT=4, SUM(id)=10, SUM(amount)=100.
CREATE TABLE books (id INT PRIMARY KEY, title VARCHAR(200) NOT NULL, author VARCHAR(160) NOT NULL, published_year SMALLINT, amount DECIMAL(10,2) NOT NULL COMMENT 'Контрольная стоимость экземпляра') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE readers (id INT PRIMARY KEY, full_name VARCHAR(160) NOT NULL, phone VARCHAR(30), registered_on DATE NOT NULL, amount DECIMAL(10,2) NOT NULL COMMENT 'Контрольный баланс читателя') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE book_issues (id INT PRIMARY KEY, book_id INT NOT NULL, reader_id INT NOT NULL, issued_on DATE NOT NULL, due_on DATE NOT NULL, returned_on DATE, amount DECIMAL(10,2) NOT NULL COMMENT 'Контрольная сумма начисления',
  CONSTRAINT fk_issue_book FOREIGN KEY (book_id) REFERENCES books(id),
  CONSTRAINT fk_issue_reader FOREIGN KEY (reader_id) REFERENCES readers(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO books VALUES (1,'Мастер и Маргарита','Михаил Булгаков',1967,10.00),(2,'Преступление и наказание','Фёдор Достоевский',1866,20.00),(3,'Война и мир','Лев Толстой',1869,30.00),(4,'Двенадцать стульев','Илья Ильф, Евгений Петров',1928,40.00);
INSERT INTO readers VALUES (1,'Анна Смирнова','+7-900-000-00-01','2026-09-01',10.00),(2,'Иван Петров','+7-900-000-00-02','2026-09-02',20.00),(3,'Мария Соколова','+7-900-000-00-03','2026-09-03',30.00),(4,'Дмитрий Волков','+7-900-000-00-04','2026-09-04',40.00);
INSERT INTO book_issues VALUES (1,1,1,'2026-10-01','2026-10-15','2026-10-12',10.00),(2,2,2,'2026-10-02','2026-10-16',NULL,20.00),(3,3,3,'2026-10-03','2026-10-17','2026-10-16',30.00),(4,4,4,'2026-10-04','2026-10-18',NULL,40.00);
CREATE TABLE access_probe (id INT PRIMARY KEY, value INT NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO access_probe(id,value) VALUES (1,10);
SELECT 'books' AS table_name,COUNT(*) AS row_count,SUM(id) AS id_sum,SUM(amount) AS amount_sum FROM books;
SELECT 'readers' AS table_name,COUNT(*) AS row_count,SUM(id) AS id_sum,SUM(amount) AS amount_sum FROM readers;
SELECT 'book_issues' AS table_name,COUNT(*) AS row_count,SUM(id) AS id_sum,SUM(amount) AS amount_sum FROM book_issues;
SELECT * FROM access_probe;
