CREATE TABLE retail_sales(
Row_ID NUMBER,
Order_ID VARCHAR(30),
Order_Date DATE,
Ship_Date DATE,
Ship_Mode VARCHAR(50),
Customer_ID VARCHAR(30),
Customer_Name VARCHAR(30),
Segment VARCHAR(50),
Country VARCHAR(50),
City VARCHAR(50),
State VARCHAR(50),
Postal_Code NUMBER,
Region VARCHAR(30),
Product_ID VARCHAR(50),
Category VARCHAR(50),
Sub_Category VARCHAR(50),
Product_Name VARCHAR(255),
Sales NUMBER,
Quantity NUMBER,
Discount NUMBER,
Profit NUMBER
);


SQL> select count(*) from retail_sales;

  COUNT(*)
----------
      9994


SQL> select round(sum(Sales),2) as total_customers from retail_sales;

TOTAL_CUSTOMERS
---------------
     2297200.86

SQL> select round(sum(profit),2) as total_profit from retail_sales;

TOTAL_PROFIT
------------
   286397.02


SQL> select count(distinct Order_ID) as total_customers from retail_sales;

TOTAL_CUSTOMERS
---------------
           5009


SQL> round(sum(Sales),2) as total_sales from retail_sales
SP2-0734: unknown command beginning "round(sum(..." - rest of line ignored.
SQL> select Category,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  group by Category order by total_sales DESC;

CATEGORY                                           TOTAL_SALES
-------------------------------------------------- -----------
Technology                                           836154.03
Furniture                                             741999.8
Office Supplies                                      719047.03

SQL> select Category,
  2  round(sum(Profit),2) as total_profit
  3  from retail_sales
  4  group by Category order by Total_profit DESC;

CATEGORY                                           TOTAL_PROFIT
-------------------------------------------------- ------------
Technology                                            145454.95
Office Supplies                                        122490.8
Furniture                                              18451.27

SQL> select REgion,
  2  ;

*
ERROR at line 2:
ORA-00936: missing expression


SQL> select Region,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  group by Region order by total_sales DESC;

REGION                         TOTAL_SALES
------------------------------ -----------
West                             725457.82
East                             678781.24
Central                          501239.89
South                            391721.91

SQL> select Segment,
  2  round(sum(Sales),2) as total_Seg_sales from retail_sales
  3  group by Segment order by total_Seg_sales DESC;

SEGMENT                                            TOTAL_SEG_SALES
-------------------------------------------------- ---------------
Consumer                                                1161401.35
Corporate                                                706146.37
Home Office                                              429653.15

SQL> select Product_Name,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  fetch first 10 rows only
  4  group by Product_Name order by total_sales DESC;
group by Product_Name order by total_sales DESC
*
ERROR at line 4:
ORA-00933: SQL command not properly ended


SQL> select Product_Name,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  group by Product_Name order by total_sales DESC
  4  fetch first 10 rows only;

PRODUCT_NAME
--------------------------------------------------------------------------------
TOTAL_SALES
-----------
Canon imageCLASS 2200 Advanced Copier
   61599.82

Fellowes PB500 Electric Punch Plastic Comb Binding Machine with Manual Bind
   27453.38

Cisco TelePresence System EX90 Videoconferencing Unit
   22638.48


PRODUCT_NAME
--------------------------------------------------------------------------------
TOTAL_SALES
-----------
HON 5400 Series Task Chairs for Big and Tall
   21870.58

GBC DocuBind TL300 Electric Binding System
   19823.48

GBC Ibimaster 500 Manual ProClick Binding System
    19024.5


PRODUCT_NAME
--------------------------------------------------------------------------------
TOTAL_SALES
-----------
Hewlett Packard LaserJet 3310 Copier
   18839.69

HP Designjet T520 Inkjet Large Format Printer - 24" Color
    18374.9

GBC DocuBind P400 Electric Binding System
   17965.07


PRODUCT_NAME
--------------------------------------------------------------------------------
TOTAL_SALES
-----------
High Speed Automatic Electric Letter Opener
   17030.31


10 rows selected.

SQL> select Customer_Name,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  group by Customer_Name order by total_sales DESC
  4  fetch first 10 rows only;

CUSTOMER_NAME                  TOTAL_SALES
------------------------------ -----------
Sean Miller                       25043.05
Tamara Chand                      19052.22
Raymond Buch                      15117.34
Tom Ashbrook                      14595.62
Adrian Barton                     14473.57
Ken Lonsdale                      14175.23
Sanjit Chand                      14142.33
Hunter Lopez                       12873.3
Sanjit Engle                      12209.44
Christopher Conant                12129.07

10 rows selected.


SQL> select TO_CHAR(Order_Date, 'Mon YYYY') as Month,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  group by TO_CHAR(Order_Date, 'Mon YYYY'),
  4   extract(year from Order_Date),
  5  extract(month from Order_Date)
  6  order by extract(year from Order_Date),
  7  extract(month from Order_Date);

MONTH             TOTAL_SALES
----------------- -----------
Jan 2014              14236.9
Feb 2014              4519.89
Mar 2014             55691.01
Apr 2014             28295.35
May 2014             23648.29
Jun 2014             34595.13
Jul 2014             33946.39
Aug 2014             27909.47
Sep 2014             81777.35
Oct 2014             31453.39
Nov 2014             78628.72

MONTH             TOTAL_SALES
----------------- -----------
Dec 2014             69545.62
Jan 2015             18174.08
Feb 2015             11951.41
Mar 2015             38726.25
Apr 2015             34195.21
May 2015             30131.69
Jun 2015             24797.29
Jul 2015             28765.33
Aug 2015             36898.33
Sep 2015             64595.92
Oct 2015             31404.92

MONTH             TOTAL_SALES
----------------- -----------
Nov 2015             75972.56
Dec 2015             74919.52
Jan 2016             18542.49
Feb 2016             22978.82
Mar 2016             51715.88
Apr 2016             38750.04
May 2016             56987.73
Jun 2016             40344.53
Jul 2016             39261.96
Aug 2016             31115.37
Sep 2016             73410.02

MONTH             TOTAL_SALES
----------------- -----------
Oct 2016             59687.75
Nov 2016             79411.97
Dec 2016             96999.04
Jan 2017             43971.37
Feb 2017             20301.13
Mar 2017             58872.35
Apr 2017             36521.54
May 2017             44261.11
Jun 2017             52981.73
Jul 2017             45264.42
Aug 2017             63120.89

MONTH             TOTAL_SALES
----------------- -----------
Sep 2017             87866.65
Oct 2017             77776.92
Nov 2017            118447.83
Dec 2017             83829.32

48 rows selected.

SQL> select State,
  2  round(sum(Sales),2) as total_sales from retail_sales
  3  group by State order by total_sales DESC
  4  fetch first 10 rows only;

STATE                                              TOTAL_SALES
-------------------------------------------------- -----------
California                                           457687.63
New York                                             310876.27
Texas                                                170188.05
Washington                                           138641.27
Pennsylvania                                         116511.91
Florida                                               89473.71
Illinois                                               80166.1
Ohio                                                  78258.14
Michigan                                              76269.61
Virginia                                              70636.72

10 rows selected.


SQL> SELECT Discount,
  2         ROUND(AVG(Profit),2) AS Avg_Profit
  3  FROM retail_sales
  4  GROUP BY Discount
  5  ORDER BY Discount;

  DISCOUNT AVG_PROFIT
---------- ----------
         0       66.9
        .1      96.06
       .15      27.29
        .2       24.7
        .3     -45.68
       .32     -88.56
        .4    -111.93
       .45    -226.65
        .5     -310.7
        .6     -43.08
        .7     -95.87

  DISCOUNT AVG_PROFIT
---------- ----------
        .8     -101.8

12 rows selected.
