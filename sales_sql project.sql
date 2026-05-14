use project;
select*from sales_project;
select Total_Sales from sales_project;
select sum(Quantity*Price) as Total_Revenue from sales_project;
select sum(Total_Sales)/count( Order_ID) as Average_Order_Value from sales_project;
select Product,sum(Quantity) as Product_Sold from sales_project group by Product order by Product_Sold desc limit 5;
select MONTHNAME(order_Date) as Month,
sum(Total_Sales) as Monthly_Sales from sales_project 
group by MONTHNAME(order_Date),Month(order_Date)
 order by Month(order_Date);
 select region,sum(Profit) as revenue from sales_project group by region order by revenue desc;
 select category,sum(profit) as Highest_Profit from sales_project group by category order by Highest_Profit desc;
 select customer_name,count(Order_ID) as purchase_frequency from sales_project group by customer_name order by purchase_frequency desc;
 select customer_name,sum(quantity*price) as revenue from sales_project group by customer_name order by revenue desc limit 5;
 select discount,sum(profit) as total from sales_project group by discount order by discount;
 select payment_mode,sum(Total_Sales) as total from sales_project group by payment_mode order by total desc;
