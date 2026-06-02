SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE';
SELECT * FROM Pracownik;
SELECT * FROM Oddzial;
SELECT * FROM PracownikOddzial;
WITH CTE AS (
    SELECT 
        Id, 
        Imie, 
        Nazwisko, 
        ROW_NUMBER() OVER (PARTITION BY Imie, Nazwisko ORDER BY Id) AS Rn
    FROM Pracownik
)
DELETE FROM CTE WHERE Rn > 1;

DELETE FROM Pracownik
WHERE Id = 9;