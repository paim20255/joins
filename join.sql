/*
 1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name.
 */
 SELECT ProductID, ProductName, UnitPrice, CategoryName
 from products
 join categories on products.CategoryID = categories.CategoryID;

/*
 2.List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name.
 */
SELECT ProductID, ProductName, UnitPrice, CompanyName
from products
join suppliers on products.SupplierID = suppliers.SupplierID
where UnitPrice >= 75;

/*
 3.List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name.
 */
 SELECT ProductID, ProductName, UnitPrice,CategoryName,CompanyName
 from products
 join categories on products.CategoryID = categories.CategoryID
 join suppliers on products.SupplierID = suppliers.SupplierID
 order by ProductName;

/*
 4. What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories.
 */
 SELECT ProductName, CategoryName, UnitPrice
 from products
 join categories on products.CategoryID = categories.CategoryID
order by UnitPrice desc
 limit 5;


/*
 5.List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany.
 */
 SELECT OrderID, ShipName, ShipAddress, CompanyName, ShipCountry
 from orders
 join shippers on orders.ShipVia = shippers.ShipperID
 where ShipCountry = 'Germany'
 order by CompanyName;

/*
 6. List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale".
 */
SELECT orders.OrderID, products.ProductID, ProductName, OrderDate, ShipName,ShipAddress
from orders
join `order details` on orders.OrderID = `order details`.OrderID
join products on `order details`.ProductID = products.ProductID
where ProductName = 'Sasquatch Ale';