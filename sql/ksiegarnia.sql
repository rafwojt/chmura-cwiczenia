-- Księgarnia
CREATE TABLE ksiazki (id INTEGER PRIMARY KEY, tytul TEXT, autor TEXT, cena REAL);

INSERT INTO ksiazki (tytul, autor, cena) VALUES
    ('Lalka', 'Bolesław Prus', 39.90),
    ('Pan Tadeusz', 'Adam Mickiewicz', 29.90),
    ('Quo vadis', 'Henryk Sienkiewicz', 34.50),
    ('Faraon', 'Bolesław Prus', 32.90),
    ('Potop', 'Henryk Sienkiewicz', 49.90),
    ('Zemsta', 'Aleksander Fredro', 19.90);

-- 1. Książki od najtańszej
SELECT tytul, cena FROM ksiazki ORDER BY cena;

-- 2. Książki tańsze niż 35 zł
SELECT tytul FROM ksiazki WHERE cena < 35;

-- 3. Liczba książek
SELECT COUNT(*) FROM ksiazki;

-- 4. Średnia cena książki w złotych
SELECT ROUND(AVG(cena), 2) AS srednia_cena FROM ksiazki;
