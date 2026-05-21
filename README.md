# pizza_sales
# 🍕 Pizza Sales Analysis Dashboard

## 📘 Overview  
This project focuses on analyzing pizza sales data to uncover key business insights such as revenue trends, customer behavior, and product performance. Using **SQL** for data extraction and **Power BI** for interactive visualization, the goal was to help stakeholders make data-driven decisions and optimize sales performance.

---

## 🎯 Project Objective  
The main objective is to design a dashboard that answers critical business questions like:  
- Which pizza types generate the highest revenue?  
- How do daily and monthly sales trends vary?  
- What are the most popular pizza categories and sizes?  
- Which time periods contribute most to total sales volume?

---

## 🧰 Tools & Technologies  
- **SQL Server** – Data cleaning, transformation, and aggregation  
- **Power BI** – Data modeling and dashboard visualization  
- **Excel / CSV** – Source dataset for analysis  

---

## 📊 Key Metrics & KPIs  
- **Total Revenue**  
- **Total Orders**  
- **Average Order Value (AOV)**  
- **Top-Selling Pizza Category**  
- **Sales by Pizza Size and Type**  
- **Monthly & Daily Sales Trends**

---

## 🧩 Power BI Dashboard Features  
- Interactive filters for **category, size, and date range**  
- Dynamic **slicers** to explore product performance  
- Trend charts for **daily and monthly revenue**  
- Visual breakdown of **top 5 pizzas by sales**  
- Clean, business-friendly layout for stakeholder reporting  

---

## 🧠 SQL Query Highlights  
Key SQL operations used in the analysis include:  
- **Aggregation:** Using `SUM()`, `COUNT()`, and `AVG()` to calculate total sales and order counts  
- **Date Functions:** Extracting month and day names from order dates for trend analysis  
- **Joins:** Combining order, pizza, and category tables for complete insights  
- **Grouping:** Grouping results by category, size, and time period  

Example snippet:
```sql
SELECT 
    DATENAME(MONTH, order_date) AS Month,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY DATENAME(MONTH, order_date)
ORDER BY Total_Revenue DESC;
