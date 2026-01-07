# Olist E-Commerce Strategic Analysis

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)

## 📖 Project Introduction
This project analyzes **~100,000 orders** from the Olist E-Commerce public dataset to identify revenue drivers, operational bottlenecks, and customer retention opportunities. 

The goal was to move beyond simple reporting and answer: **"How can Olist scale beyond its current $15.88M revenue milestone?"** The analysis revealed a critical "Leaky Bucket" problem with customer retention and a direct correlation between logistics performance and brand sentiment.

---

## 📂 Repository Structure

| Folder | Description |
| :--- | :--- |
| **`01_SQL_Scripts`** | ETL scripts used to join 9 relational tables, handle NULL values, and translate categories. |
| **`02_PowerBI`** | The `.pbix` file containing the interactive dashboard and calculated DAX measures. |
| **`03_Presentation`** | A PDF export of the "Strategic Recommendations" slide deck. |
| **`04_Data_Schema`** | Documentation of the entity relationships (ERD). |

---

## 🧹 Data Cleaning & Engineering (SQL)

Before analysis, the raw data required significant transformation using **SQL**.
* **Joins:** Consolidated 9 relational tables (Orders, Customers, Payments, Reviews, Products, etc.) into a single master view.
* **Localization:** Used `COALESCE` to handle missing Portuguese-to-English translations for product category names.
* **Feature Engineering:** Created new columns for `delivery_delay_time` (Actual Delivery - Estimated Delivery) to analyze logistics performance.
* **Filtering:** Removed canceled orders to focus strictly on completed financial transactions.

---

## 📊 Key Insights & Visualizations

### 1. Financial Performance
* **Total Revenue:** $15.88 Million.
* **Average Order Value (AOV):** $160.91.
* **Top Category:** Health & Beauty (`beleza_saude`) is the #1 revenue driver, followed by Watches.
* **Seasonality:** Revenue shows distinct spikes in **November**, correlating with Black Friday promotions.

<img width="691" height="377" alt="olist dashboard 1" src="https://github.com/user-attachments/assets/68c11ce1-16a1-428e-861c-9b231556e8dd" />


### 2. Geographic Dominance
* **Core Market:** **67%** of all revenue is generated in the Southeast region.
* **The Hub:** **São Paulo (SP)** alone contributes **~42%** of total sales volume.
* **Insight:** Marketing spend outside the Southeast yields diminishing returns compared to the core SP-RJ-MG triangle.

<img width="681" height="379" alt="olist dashboard 2" src="https://github.com/user-attachments/assets/397ca0f2-bc56-4577-b6c0-64eb62457689" />


### 3. The "Pain Point": Logistics vs. Satisfaction
* **Correlation:** A scatter plot analysis confirmed a strong **negative correlation** between delivery days and review scores.
* **The "Late" Impact:** While 92% of orders are on time, the **~8,000 late orders** generate the vast majority of 1-star reviews.
* **Problem Categories:** "Office Furniture" and "Small Appliances" suffer the most from shipping delays.

<img width="688" height="381" alt="olist dashboard 3" src="https://github.com/user-attachments/assets/3f583447-57a6-4bee-90bb-b0ceecca2ea2" />


### 4. Retention Reality (The "Leaky Bucket")
* **Churn Rate:** **97%** of customers are one-time buyers.
* **Loyalty:** Only **~3%** of users return for a second purchase.
* **Opportunity:** The business is heavily reliant on acquisition. A slight increase in retention could drastically lower Customer Acquisition Costs (CAC).

---

## 🚀 Business Recommendations

Based on the data, the following strategic actions are recommended:

1.  **Logistics Optimization:** Renegotiate shipping contracts for the **Southeast region** specifically for heavy items (Furniture) to eliminate the 8% "Late Delivery" rate.
2.  **Retention Program:** Launch a "Second Purchase" coupon campaign targeting the **Health & Beauty** segment, as this is the highest volume category with the lowest barrier to re-entry.
3.  **Geographic Focus:** Concentrate marketing budgets on the **São Paulo** region where AOV and conversion rates are highest, rather than diluting spend across the North/Northeast.

---

## 📬 Contact
* **Author:** OYINKANSOLA OJUGBELE.
* **LinkedIn:** [[www.linkedin.com/in/ojugbeleoyinkansola](url)]
* **Email:** [ojugbeletoibat@gmail.com]
