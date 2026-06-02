USE [WASE13]
GO

/****** Object:  Table [dbo].[Kontrachent]    Script Date: 13.04.2025 08:50:23 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO
-- Kontrahent
CREATE TABLE [dbo].[Kontrahent](
	[ID] [int] Identity(1,1) NOT NULL,
	[AKRONIM] [varchar](40) NOT NULL,
	[NAZWA] [varchar](200) NOT NULL,
	[MIASTO] [varchar](50) NOT NULL
) ON [PRIMARY]
GO

-- Pracownik
create table [dbo].[Pracownik]
(
id int Identity(1,1) not null,
akronini varchar(40) not null,
nazwisko varchar(50) not null,
)
go

-- Produkt
CREATE TABLE Produkt (
    Id INT IDENTITY NOT NULL,
    Indeks VARCHAR(50) NOT NULL,
    Ean VARCHAR(13) NOT NULL,
    Nazwa VARCHAR(200) NOT NULL
);

-- Zamowienie
CREATE TABLE Zamowienie (
    Id INT IDENTITY NOT NULL,
    Numer VARCHAR(50) NOT NULL,
    DataZamowienia DATE NOT NULL,
    DataRealizacji DATE NOT NULL,
    KontrahentId INT NOT NULL,
    PracownikId INT NOT NULL
);

-- PozycjaZamowienia
CREATE TABLE PozycjaZamowienia (
    Id INT IDENTITY NOT NULL,
    ZamowienieId INT NOT NULL,
    ProduktId INT NOT NULL,
    Ilosc DECIMAL(18,3) NOT NULL,
    Cena DECIMAL(12,2) NOT NULL
);

-- TWORZENIE luczy g³ównych

ALTER TABLE dbo.Kontrahent ADD CONSTRAINT pkKontrahent PRIMARY KEY (Id)
go
ALTER TABLE dbo.Pracownik ADD CONSTRAINT pkPracownik PRIMARY KEY (Id)
go
ALTER TABLE dbo.Produkt ADD CONSTRAINT pkProdukt PRIMARY KEY (Id)
go
ALTER TABLE dbo.Zamowienie ADD CONSTRAINT pkZamowienie PRIMARY KEY (Id)
go
ALTER TABLE dbo.PozycjaZamowienia ADD CONSTRAINT pkPozycjaZamowienia PRIMARY KEY (Id)
go

-- TWORZENIE KLUCZY OBCYCH
ALTER TABLE dbo.Zamowienie 
ADD CONSTRAINT fkZamowienieKontrahent
FOREIGN KEY (KontrahentId)
REFERENCES dbo.Kontrahent(Id)

ALTER TABLE dbo.Zamowienie
ADD CONSTRAINT fkZamowieniePracownik
FOREIGN KEY (PracownikId)
REFERENCES dbo.Pracownik(Id)

ALTER TABLE dbo.PozycjaZamowienia
ADD CONSTRAINT fkPozycjaZamowienie
FOREIGN KEY (ZamowienieId)
REFERENCES dbo.Zamowienie(Id);

ALTER TABLE dbo.PozycjaZamowienia
ADD CONSTRAINT fkPozycjaProdukt
FOREIGN KEY (ProduktId)
REFERENCES dbo.Produkt(Id);