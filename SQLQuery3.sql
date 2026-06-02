select * from Production.Product
select * from Production.ProductCategory
select * from Production.ProductSubcategory
select * from Production.ProductModel
select * from Production.UnitMeasure


select
Name
, ProductNumber 
, Color
, SafetyStockLevel
, ReorderPoint
, StandardCost

From Production.Product

select
Name as Nazwa
, ProductNumber as Indeks
, Color as Kolor
, SafetyStockLevel as ZapasBezpieczeñstwa
, ReorderPoint as PunktZamawiania
, StandardCost as KosztEwidencyjny

From Production.Product
where Color is not null

-- przyk³ad grupowania ( u¿ycie klauzuli GROUP BY)
select Color, COUNT(*)
From Production.Product
GROUP BY Color

SELECT Color as Kolor, COUNT(*) as IloscPozycji
FROM Production.Product
GROUP BY Color
ORDER BY IloscPozycji DESC

--filtrowanie na pozycjach zagregowanych
SELECT Color as Kolor, COUNT(*) as IloscPozycji
FROM Production.Product
GROUP BY Color
HAVING COUNT(*) >10

--Odrzucenie null grupowanie po kolorze, odrzucenie ma³ych iloœci
SELECT Color as Kolor, COUNT(*) as IloscPozycji
FROM Production.Product
WHERE Color is not NULL -- Odrzucenie pozycji bez koloru
GROUP BY Color
HAVING COUNT(*) > 10
ORDER BY IloscPozycji

-- WEryfikacja duplikacji nazw
SELECT Name,COUNT(*)
FROM Production.Product
GROUP BY Name
HAVING COUNT(*)>1

-- G³upi przyk³ad , ale pokazuj¹cy dzia³anie funkcjii agreguj¹cych
SELECT Color
, min(standardcost) as KosztMinimalny
, avg (standardcost) as KosztSredni
, max (standardcost) as KosztMaksymalny
, COUNT (*) as IloscPozycji
from Production.Product
where Color is not null
group by Color 

-- Wyra¿enia, funkcje wbudowane
-- Produkty których nazwa zaczuna siê od litery M
select *
from Production.Product
where name like 'm%'

select *
from Production.Product
where LEFT(Name,1) = 'm'

-- Produkty które zawieraj¹ "bar
Select *
from Production.Product
where Name like '% bar %'  --s³owo bar


Select *
from Production.Product
where Name like '%bar%'    -- ci¹g znaków

Select *
from Production.Product
where Name like '%44' 

-- Przyk³ad klauzuli DISTINCT

select distinct color from Production.Product

--Przyk³ad w kolorze czerwonym lub bia³ym
select *
from Production.Product
where Color= 'red' or Color = 'white'

select *
from Production.Product
where Color like 'red' or Color like 'white'

select *
from Production.Product
where Color in ('red', 'white') --przyk³ad u¿ycia operatora in

select *
from Production.Product
where ProductNumber like '%R92%' -- ci¹g znaków "R92"

-- z kodem "R92 i czarne

select *
from Production.Product
where ProductNumber like '%R92%' and Color like 'black'

-- Produkty gdzie, których nazwa zaczyna siê literami L, B lub M i s¹ czarne

select *
from Production.Product
where (Name like 'l%' or Name like 'b%' or Name like 'm%') and Color like 'black'

-- 2 rozwi¹zanie
select *
from Production.Product
where LEFT(Name,1)= 'l' or LEFT(Name,1) = 'b' or LEFT(Name,1) = 'm' and Color like 'black'

--3

select *
from Production.Product
where LEFT(Name,1)in ('l' , 'b', 'm') and Color in ('black')

--4

select *
from Production.Product
where LEFT(Name,1) in ('l' , 'b', 'm')
)as t 
where Color in ('black')