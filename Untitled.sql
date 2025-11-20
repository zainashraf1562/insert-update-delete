-- 1
INSERT INTO `northwind`.`Suppliers`
(`SupplierID`,`CompanyName`,`ContactName`,`ContactTitle`,`Address`,`City`,`Region`,`PostalCode`,
`Country`,`Phone`,`Fax`,`HomePage`)
VALUES
(30,
"pluralsight","raymond","proffesor","1111 potato ave","potato","potato",12345,"potato",09876543,"potatofax","potato");

-- 2
INSERT INTO `northwind`.`Products`
(`ProductID`,
`ProductName`,
`SupplierID`,
`CategoryID`,
`QuantityPerUnit`,
`UnitPrice`,
`UnitsInStock`,
`UnitsOnOrder`,
`ReorderLevel`,
`Discontinued`)
VALUES
(79,"potato",30,4,6,2,29,11,0,0);

-- 3
select p.productname, s.companyname
from products p left join suppliers s 
on p.supplierid = s.supplierid;

-- 4
Update northwind.products
set unitprice = 2 + (2 * 0.15)
where productid = 78;

-- 5
select p.productname, p.unitprice
from products p
inner join suppliers s on p.supplierid = s.supplierid
where s.supplierid = 30;

-- 6
Delete from products
where productid = 78;

-- 7
Delete from suppliers
where supplierid = 30;

-- 8
select *
from products;

-- 9 
select *
from suppliers;


