LOAD DATA
INFILE 'M:\Portofolio_projects\Retail_sales_analysis\Exxcel\superstore1.csv'
INTO TABLE retail_sales
APPEND
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
Row_ID,
Order_ID,
Order_Date DATE "MM/DD/YYYY",
Ship_Date DATE "MM/DD/YYYY",
Ship_Mode,
Customer_ID,
Customer_Name,
Segment,
Country,
City,
State,
Postal_Code,
Region,
Product_ID,
Category,
Sub_Category,
Product_Name,
Sales,
Quantity,
Discount,
Profit
)