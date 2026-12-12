# Food Delivery Analytics Project

**End-to-End Data Analytics Project using Python, MySQL, Power BI and A/B Testing**

## 1. Project Overview

This project focuses on analyzing food delivery operations to understand order performance, revenue trends, customer purchasing behavior, delivery efficiency, and cancellation patterns.

The project uses Python for data cleaning and exploratory data analysis, MySQL for business analysis, and Power BI for interactive dashboard development.

## 2. Business Problem

Food delivery businesses need to monitor order performance, revenue, delivery time, customer behavior, and cancellations.

This project analyzes historical food delivery data to identify business trends and provide data-driven insights that can support operational decision-making.

## 3. Project Objectives

- Analyze overall order performance.
- Understand revenue trends.
- Compare city-wise business performance.
- Analyze customer purchasing behavior.
- Identify cancellation patterns.
- Evaluate delivery time and traffic impact.
- Build an interactive Power BI dashboard.

## 4. Dataset Description

- Dataset: Food Order Delivery Dataset
- Total Records: 100,002
- Total Columns: 23
- Data Format: CSV

**Dataset Source:** [Kaggle – Food Order Delivery Dataset](https://www.kaggle.com/datasets/srisyra02/food-order-delivery-dataset)

## 5. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and EDA |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Jupyter Notebook | Data analysis |
| MySQL | Business analysis using SQL |
| Power BI | Interactive dashboard |
| DAX | KPI calculations |
| Git & GitHub | Version control |

## 6. Project Workflow

1. Dataset collection
2. Data understanding
3. Data cleaning using Python
4. Exploratory Data Analysis
5. Database creation in MySQL
6. SQL business analysis
7. Power BI dashboard development
8. Business insights and recommendations

## 7. SQL Business Analysis

The project includes 17 SQL business analysis queries covering:

- Total orders and revenue
- Monthly revenue analysis
- City-wise revenue
- Payment method analysis
- Order status analysis
- Average delivery time
- Traffic impact on delivery
- Driver vehicle performance
- Driver availability
- Customer purchase behavior
- Top 10 customers
- Food item performance
- City-wise cancellation rate
- Payment-wise cancellation rate
- Vehicle-wise cancellation rate
- Traffic-wise cancellation rate
- Traffic level vs order status

## 8. Power BI Dashboard

The Power BI dashboard contains 6 KPI cards and 5 charts to monitor important business metrics.

Dashboard KPIs:
- Total Orders
- Total Revenue
- Delivered Orders
- Cancelled Orders
- Cancellation Rate
- Average Delivery Time

Dashboard charts:
- City-wise Revenue
- Order Status Distribution
- Payment Method Analysis
- Delivery Time Analysis
- Cancellation Analysis

## 9. Key Business Insights

- Total dataset records: 100,002.
- Delivered orders: 85,199.
- Delivered revenue: 22,917,615.13.
- Cancelled orders: 9,812.
- Overall cancellation rate: approximately 9.81%.
- Average delivered order duration: approximately 37.55 minutes.
- Zagazig recorded the highest delivered revenue among the cities.
- Giza recorded the highest city-wise cancellation rate.

## 10. Project Folder Structure

```text
Food_Delivery_Analytics/
│
├── data/
│   └── order_delivery_cleaned.csv
│
├── python/
│   └── 01_data_understanding.ipynb
│
├── sql/
│   └── 01_business_analysis.sql
│
├── powerbi/
│   └── Power BI Dashboard
│
├── ab_testing/
│
├── screenshots/
│
├── .gitignore
└── README.md
```

## 11. How to Run the Project

1. Clone this repository.
2. Download the dataset from Kaggle.
3. Place the CSV file inside the `data` folder.
4. Run the Python notebook using Jupyter Notebook.
5. Create the MySQL database and import the cleaned dataset.
6. Execute SQL queries from the `sql` folder.
7. Open the Power BI dashboard file in Power BI Desktop.

## 12. Future Improvements

- Complete A/B testing with experimental and control groups.
- Add more interactive dashboard features.
- Perform deeper customer segmentation.
- Develop advanced delivery performance analysis.

## 13. Author

**Shubham Biradar**

MSc Computer Science | Aspiring Data Analyst

**GitHub:** [Shubham-bi123](https://github.com/Shubham-bi123)

---

*This project was developed as a practical portfolio project to demonstrate data cleaning, SQL analysis, data visualization, and business analytics skills.*