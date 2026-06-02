select * from Production.Product
select * from Production.ProductCategory
select * from Production.ProductSubcategory
select * from Production.ProductModel
select * from Production.UnitMeasure

select Production.ProductCategory.Name, Production.ProductSubcategory.Name
from Production.ProductCategory
left outer join Production.ProductSubcategory on Production.ProductCategory.ProductCategoryID=Production.ProductCategory.ProductCategoryID

select psc.Name, psc.Name
From Production.ProductCategory as pc
left outer join Production.ProductSubcategory as psc on pc.ProductCategoryID=psc.ProductCategoryID

--