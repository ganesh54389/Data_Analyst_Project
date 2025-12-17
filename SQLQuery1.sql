
use blinkitdb;



select * from blinkit_data;

update  blinkit_data
set Item_Fat_Content=
case
when Item_Fat_Content in ('LF', 'low fat') then 'Low Fat'
when Item_Fat_Content='reg' then 'Regular'
else Item_Fat_Content
end;

select * from blinkit_data;
select distinct(Item_Fat_Content) from blinkit_data;

select cast(sum(total_sales)/1000000 as decimal(10,2)) as total_sales from blinkit_data;

select cast(avg(Total_Sales) as decimal(10,0) ) as Average_Sales from blinkit_data;
SELECT COUNT(*) AS No_of_Orders
FROM blinkit_data;

SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM blinkit_data;


select * from blinkit_data;

select Item_Fat_Content,cast(sum(total_sales) as decimal(10,2) )as total_sales from blinkit_data
group by Item_Fat_Content;



select * from blinkit_data;

select top 5  Item_Type ,cast(sum(total_sales) as decimal(10,2) ) as total_sales,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
COUNT(*) AS No_of_items,
cast(avg(Total_Sales) as decimal(10,1) ) as Avg_Sales
from blinkit_data
group by Item_Type 
order by total_sales 
asc  ;


/* D. Fat Content by Outlet for Total Sales */

SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM blinkit_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;




/*E. Total Sales by Outlet Establishment*/
SELECT Outlet_Establishment_Year, 
cast(sum(total_sales) as decimal(10,2) ) as total_sales,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
COUNT(*) AS No_of_items,
cast(avg(Total_Sales) as decimal(10,1) ) as Avg_Sales
FROM blinkit_data
GROUP BY Outlet_Establishment_Year
ORDER BY total_sales desc;

/*F. Percentage of Sales by Outlet Size*/

SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;



/*G. Sales by Outlet Location*/



SELECT Outlet_Location_Type, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;




/*H. All Metrics by Outlet Type:*/
SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;





