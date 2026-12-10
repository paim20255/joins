/*
 1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name.
 */
 SELECT ProductID, ProductName, UnitPrice, CategoryName
 from products
 left join categories on products.CategoryID = categories.CategoryID;
