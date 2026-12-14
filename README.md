# 📊 Smart Retail Intelligence & Profit Leak Detector

An end-to-end Retail Business Intelligence & Profit Optimization solution built using **Excel, SQL Server, Python, and Power BI** on a 9,994-record Superstore retail dataset.

---

## 🎯 Business Problem
Despite generating **$2.30M** in total revenue across 5,009 orders, overall profit margins were constrained at **12.47%** (`$286.40K` net profit) due to unmonitored heavy discounting and loss-making sub-categories.

---

## 🛠️ Tech Stack & Pipeline
1. **Excel (`02_Data_Cleaning`):** Data deduplication, date standardization, and missing-value validation across 9,994 records.
2. **SQL Server (`03_SQL_Queries`):** Relational schema setup, YoY growth analysis, regional profitability, and discount-tier aggregations.
3. **Python (`04_Python_Scripts` & `05_EDA_Analysis`):** Feature engineering (`Discount_Tier`, `Shipping_Days`, `Profit_Status`), exploratory visualizations, and Linear Regression demand forecasting.
4. **Power BI (`06_PowerBI`):** Interactive 3-page executive dashboard powered by 12 custom DAX measures (`_Key_Measures`).

---

## 🔍 Key Analytical Findings
- **Primary Profit Leak:** Identified **$156.13K** in total profit leakage across **1,318 loss-making orders** (**26.31%** loss order rate).
- **Discount Threshold:** Orders with **0%–20% discount** remain profitable, whereas discounting above **20%** (`21–40%` and `41%+` tiers) consistently erodes margins into negative territory.
- **Category & Sub-Category Risk:** **Tables**, **Bookcases**, and **Supplies** are the primary loss drivers within the Furniture and Office Supplies categories.
- **Slow-Moving Dead Stock:** Flagged **12 slow-moving, loss-making products** (`-$1,773.15` net loss) as immediate liquidation or repricing candidates.

---

## 📈 Power BI Dashboard Pages
1. **Executive Overview:** High-level KPIs (`$2.30M` Sales, `$286.40K` Profit, `12.47%` Margin), monthly sales/profit trends, sub-category performance, and regional/segment breakdowns.
2. **Profit Leak Detector:** Root-cause discount impact analysis, conditional red/teal sub-category & discount-tier charts, scatter plot break-even view, and top loss-making products.
3. **Inventory & Product Risk Intelligence:** Liquidation candidates table, category/sub-category volume treemap, and shipping mode profitability vs. delivery speed.

---

## 📸 Dashboard Preview
### 1. Executive Overview
![Executive Overview](08_Screenshots/03_PowerBI_Executive_Summary.png)

### 2. Profit Leak Detector
![Profit Leak Detector](08_Screenshots/04_PowerBI_Profit_Leak_Detector.png)

### 3. Inventory & Product Risk
![Inventory & Product Risk](08_Screenshots/05_PowerBI_Inventory_Product_Risk.png)

---

## 📁 Folder Structure
- `01_Dataset/` — Raw dataset
- `02_Data_Cleaning/` — Cleaned CSV/Excel files
- `03_SQL_Queries/` — SQL Server analytical scripts
- `04_Python_Scripts/` — EDA & forecasting notebooks
- `05_EDA_Analysis/` — Exported Python charts
- `06_PowerBI/` — `Smart_Retail_Intelligence.pbix`
- `08_Screenshots/` — Dashboard & query visual captures
