
<div align="center">

# 🛒 Global Store Sales Analysis

### End-to-end analysis of 51,290 order lines across 25,035 unique orders
## Excel → SQL Server → Python → Power BI

![Excel](https://img.shields.io/badge/Excel-217346?logo=microsoftexcel&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?logo=microsoftsqlserver&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![DEPI](https://img.shields.io/badge/DEPI-Data%20Analysis%20Track-2DD4BF)

</div>

![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0002.jpg)

---

## 📌 Overview

A team-based data analysis project that takes the Global Superstore dataset, covering orders from **January 2011 to December 2014**, through a complete end-to-end analytics workflow.

The dataset contains **51,290 order lines representing 25,035 unique orders**.

The workflow includes data cleaning and preparation in Microsoft Excel, relational data modeling and querying using SQL Server, exploratory data analysis (EDA) using Excel and Python, and interactive dashboard development using Power BI and Excel.

The goal is to answer one key business question:

**Where does the business make money, where does it lose it, and what should it do about it?**

---

## ⚡ Headline Results

| Metric | Value |
|---|---|
| Total Order Lines | 51,290 |
| Unique Orders | **25,035** |
| Total Sales | **$12.64M** |
| Total Profit | **$1.47M** |
| Profit Margin | **11.61%** |
| Customers | **1,590** |
| Average Order Value | **$505** |
| Units Sold | **178,312** |
| Average Shipping Time | **4 days** |
| Average Discount | **14.29%** |
| Loss-Making Order Lines | **24.45%** |

---

## 🔍 Key Findings

- **Growth:** Sales rose every year, from $2.26M (2011) to $4.30M (2014); profit doubled from $249K to $504K.
- **Seasonality:** November ($1.55M) and December ($1.58M) are the peak months; February is the lowest ($544K).
- **Categories:** Technology leads in sales ($4.74M) and profit ($664K). Copiers ($259K) and Phones ($217K) are the top profit sub-categories.
- **Problem Area:** Tables is the only loss-making sub-category (−$64K), with an average discount near 29%.
- **Discounts:** Discounts up to 20% stay profitable; above 20%, average profit turns negative, and at 57% it reaches −$526 per order.
- **Markets:** APAC ($3.59M), EU ($2.94M), US ($2.30M), and LATAM ($2.16M) carry the business. EMEA sells slightly more than Africa but earns half the profit.
- **Customers:** Consumer represents 51.5% of sales. Most customers were acquired in 2011, and the returning customer base keeps growing.
- **Shipping:** Standard Class handles 59.6% of orders, with an average shipping time of approximately 5 days.

---

## ✅ Recommendations

1. **Cap discounts at 20%** to reduce margin losses caused by excessive discounting.
2. **Review Tables performance**, including pricing, supplier costs, discounts, and underperforming products.
3. **Continue investing in Technology**, especially Copiers and Phones.
4. **Prepare for Q4 demand** through inventory and marketing planning, while exploring promotions during slower months (January–February).
5. **Investigate EMEA's low profitability** while continuing to develop APAC, EU, and US markets.
6. **Rebuild customer acquisition efforts** to address the slowdown in new customer acquisition after 2011.
7. **Use Standard Class as the default shipping option** and consider offering faster shipping as a paid upgrade.

---

## 🔄 Workflow

The project follows a structured end-to-end data analysis process:

| Phase | Description | Tool |
|---|---|---|
| 1. Data Preparation | Inspect, clean, and organize the raw dataset (`cleaned_data.xlsx`) | Excel |
| 2. Data Storage | Design the star schema, create staging tables, and perform validation checks | SQL Server |
| 3. KPI Definition | Define 12 KPIs and maintain consistent calculations across tools | SQL / DAX |
| 4. Data Exploration | Perform descriptive statistics, product, market, discount, and trend analysis | Excel / Python |
| 5. Visualization | Build an interactive report and stakeholder dashboard | Power BI / Excel |
| 6. Insights | Present key findings and actionable business recommendations | All Tools |
| 7. Documentation | Organize project deliverables, README, and presentation | GitHub |

---

## 🗄️ Data Model

The `DEPI_Sales` database follows a **Star Schema** consisting of one fact table and four dimension tables.

| Table | Description |
|---|---|
| `Fact` | Sales transactions and numerical measures |
| `Dim_Product` | Product names, categories, and sub-categories |
| `Dim_Customer` | Customer information and segments |
| `Dim_Geography` | Geographic information, markets, and regions |
| `Dim_Shipping` | Shipping modes and order priorities |

**Relationships:**

- `Fact.ProductKey` → `Dim_Product.ProductKey`
- `Fact.CustomerID` → `Dim_Customer.CustomerID`
- `Fact.GeographyKey` → `Dim_Geography.GeographyKey`
- `Fact.ShippingKey` → `Dim_Shipping.ShippingKey`

**Validation checks** (`Data_Validation.sql`):

- Row counts per table.
- Duplicate primary keys.
- Orphan foreign keys.
- Missing values in key columns.

> Postal Code is empty for 41,296 rows because postal codes exist only for US orders. It is not used in any KPI.

---

## 📊 Key Performance Indicators (KPIs)

The project defines 12 core KPIs to evaluate sales, profitability, customer performance, and operational efficiency.

| # | KPI | Definition |
|---|---|---|
| 1 | Total Sales | Sum of Sales |
| 2 | Total Profit | Sum of Profit |
| 3 | Profit Margin | (Total Profit ÷ Total Sales) × 100 |
| 4 | Order Count | Distinct Order IDs, not total order lines |
| 5 | Average Order Value (AOV) | Total Sales ÷ Unique Orders |
| 6 | Customer Count | Distinct Customer IDs |
| 7 | Sales per Customer | Total Sales ÷ Customer Count |
| 8 | Orders per Customer | Unique Orders ÷ Customer Count |
| 9 | Average Shipping Days | Average of Ship Date − Order Date |
| 10 | Average Discount | Mean discount across order lines |
| 11 | Loss-Making Line Share | Order lines with Profit < 0 ÷ Total Order Lines |
| 12 | YoY Sales Growth | (This Year Sales − Last Year Sales) ÷ Last Year Sales × 100 |

> **Important:** The dataset contains 51,290 order lines but only 25,035 unique orders. Order Count and AOV are calculated using distinct Order IDs to avoid double-counting orders.

---

## 📁 Repository Structure

```text
├── data/
│   ├── superstore_data.csv          # Raw dataset
│   └── cleaned_data.xlsx            # Cleaned dataset (Full_Data sheet)
│
├── sql/
│   ├── Database_Creation.sql        # Tables, keys, and data loading
│   ├── Data_Validation.sql          # Data quality checks
│   └── KPIs.sql                     # KPI queries
│
├── python/
│   └── python_file.ipynb            # Exploratory Data Analysis
│
├── excel/
│   ├── EDA_workbook.xlsx            # Pivot-based EDA
│   └── Excel_Dashboard.xlsx         # Interactive dashboard
│
├── powerbi/
│   └── Global_Store_Sales.pbix      # 5-page Power BI report
│
├── docs/
│   ├── Business_Questions_KPIs.pdf
│   └── Final_Presentation.pptx
│
├── images/                          # Dashboard screenshots
└── README.md
```

---

## ▶️ How to Reproduce

1. **Excel:** Open `cleaned_data.xlsx` and use the `Full_Data` sheet.
2. **SQL Server:** Create the `DEPI_Sales` database, load the cleaned data into the staging tables, then execute `Database_Creation.sql`, `Data_Validation.sql`, and `KPIs.sql` in the appropriate order.
3. **Python:** Open `python_file.ipynb` in Google Colab or Jupyter, upload the cleaned dataset, and run all cells. Required libraries: `pandas`, `matplotlib`, and `openpyxl`.
4. **Power BI:** Open the `.pbix` file or connect Power BI to the `DEPI_Sales` database.
5. **Excel Dashboard:** Open `Excel_Dashboard.xlsx` to explore the interactive dashboard.

---

## 🖼️ Dashboards

The Power BI report consists of five interactive pages, each focusing on a different aspect of business performance.

| Power BI Page | Focus |
|---|---|
| Overview | Sales, orders, customers, profit, and margin |
| Customer Analysis | Top customers, new vs. returning customers, and segments |
| Sales Analysis | Markets, products, categories, and monthly trends |
| Profitability Analysis | Sub-category profit, discount vs. profit, and loss-making lines |
| Shipping Analysis | Shipping modes, delivery time, and shipping costs |

### Power BI Dashboard

![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0001.jpg)
![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0002.jpg)
![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0003.jpg)
![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0004.jpg)
![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0005.jpg)
![Dashboard Preview](05_dashboard/powerbi/screenshots/DEPI%20Final%20Project-2_page-0006.jpg)

### Excel Dashboard

![Excel Dashboard](05_dashboard/excel/screenshots/excel_dashboard.jpeg)

---

## 👥 Team Members & Roles

| Team Member | Role & Responsibilities |
|---|---|
| [Mostafa Mahrous](https://www.linkedin.com/in/mostafamahrousmoghazy/) | Team Leader, Project Coordination, Data Analysis, and Supporting All Project Phases |
| [Mohamed Magdy](https://www.linkedin.com/in/mohamed-magdy-accounting-finance/) | Data Cleaning, Data Preparation, and Data Organization |
| [Rahma Saad](https://www.linkedin.com/in/rahma-saad-1a1041387/) | Exploratory Data Analysis (EDA), Business Insights & Findings |
| [Abdullah Elmenshawy](https://www.linkedin.com/in/abdullah-elmenshawy-28b509300/) | Dashboard Development and Data Visualization |
| [Mohamed Elbrkawy](https://www.linkedin.com/in/mohamed-ahmed-elberkawy-5b526b36a/) | SQL Development, Data Storage, and Data Querying |


👨‍🏫 Instructor: [ENG. Kareem Bakli](https://www.linkedin.com/in/kareem-bakli-b48228138/)

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data Cleaning, Organization, EDA, and Interactive Dashboards |
| SQL Server | Database Design, Star Schema, Data Validation, and KPI Queries |
| Python | Exploratory Data Analysis, Statistical Analysis, and Data Visualization |
| Power BI | Interactive Dashboards and Business Intelligence Reporting |
| GitHub | Version Control, Team Collaboration, and Project Documentation |

---

## 🎯 Expected Outcomes & Deliverables

- **Sales Performance Evaluation:** Assess revenue, profitability, and key business indicators.
- **Product Performance Analysis:** Identify top-performing products, categories, and growth opportunities.
- **Trend & Segmentation Analysis:** Discover patterns across time, regions, markets, and customer segments.
- **Profitability Analysis:** Identify loss-making products and evaluate the impact of discounting.
- **Strategic Business Insights:** Provide actionable recommendations to support data-driven decision-making.
- **Interactive BI Dashboards:** Transform raw sales data into meaningful and accessible visual insights.
- **End-to-End Analytical Workflow:** Demonstrate practical experience across Excel, SQL Server, Python, and Power BI.

---

<div align="center">

**DEPI Data Analysis Track**

*Turning Data into Insights.*

</div>
