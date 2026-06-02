CREATE TABLE Produkt
(
Id INT IDENTITY,
Kod VARCHAR (50) NOT NULL,
Nazwa VARCHAR (100) NOT NULL
);
GO

CREATE TABLE Kategoria
(
Id INT ,
Nazwa VARCHAR (50) NOT NULL
);
GO

ALTER TABLE Kategoria
ADD PRIMARY KEY (id);
GO
ALTER TABLE Produkt
ADD PRIMARY KEY (id);
GO
ALTER TABLE Produkt
ADD CONSTRAINT fk_produkt_kategoria
FOREIGN KEY (kategoria_id)
REFERENCES kategoria(id);
GO
INSERT INTO Kategoria (nazwa) VALUES 
('Budowlane'),
('Ksi¹¿ki');
GO
INSERT INTO Produkt (kod, nazwa) VALUES
('BUD101', 'M³otek'),
('BUD102', 'Œrubokrêt p³aski'),
('BUD103', 'Pi³a rêczna'),
('KS101', 'Krzy¿acy'),
('KS102', 'Pan Tadeusz');
GO
CREATE VIEW widok_kategoria_kod AS
SELECT k.nazwa AS nazwa_kategorii, p.kod AS kod_towaru
FROM produkt p
JOIN kategoria k ON p.kategoria_id = k.id;
Go
