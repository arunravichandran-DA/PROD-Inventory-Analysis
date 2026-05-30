<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,14,20&height=180&section=header&text=Product%20Inventory%20%26%20Supply%20Chain%20Analysis&fontSize=32&fontColor=fff&animation=fadeIn&fontAlignY=35&desc=SQL%20•%20Excel%20•%20Power%20BI%20|%20Demand%20Forecasting%20%26%20Loss%20Optimization&descAlignY=55&descSize=16"/>

<p align="center">
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" />
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white" />
  <img src="https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white" />
  <img src="https://img.shields.io/badge/Supply%20Chain-0D1117?style=for-the-badge&logo=databricks&logoColor=white" />
</p>

---

## 📝 Project Overview

This project analyzes **product inventory data across 20 consumer electronics products** spanning **2021–2026** to uncover supply-demand imbalances, forecast shortages, and quantify financial losses. The end-to-end pipeline uses **SQL Server** for data processing, **Excel** for cleaning, and **Power BI** for interactive dashboards.

### 🎯 Business Questions Answered

- What is the daily supply-demand gap across the product portfolio?
- Which products face the most severe supply shortages?
- How much revenue is lost due to unmet demand?
- What seasonal or trend patterns exist in demand and availability?
- Where should inventory restocking be prioritized?

---

## 📈 Dashboards

### Dashboard 1 — Demand & Availability Overview

<p align="center">
  <img src="Screen-short/first-pic.png" width="100%" alt="Demand & Availability Dashboard" />
</p>

**Key Metrics:**

| Metric | Value |
|:-------|:-----:|
| Average Demand per Day | **48.65 units** |
| Average Availability per Day | **24.70 units** |
| Total Supply Shortage | **61K units** |

> 💡 **Insight:** Daily demand is nearly **2x the available supply**, indicating a systemic inventory shortfall across the product line. The 61K total supply shortage represents significant missed sales opportunities.

---

### Dashboard 2 — Profit & Loss Analysis

<p align="center">
  <img src="Screen-short/second-pic.png" width="100%" alt="Profit & Loss Dashboard" />
</p>

**Key Metrics:**

| Metric | Value |
|:-------|:-----:|
| Total Profit | **$301K** |
| Total Loss (Unmet Demand) | **$8M** |
| Average Daily Loss | **$2.97K** |

> 💡 **Insight:** The business is losing **$8M** in potential revenue due to supply shortages — that's **26x the total profit**. Closing even a fraction of this gap would dramatically improve the bottom line.

---

## 🔍 Key Findings & Recommendations

### Findings

| # | Finding | Impact |
|---|---------|--------|
| 1 | Demand exceeds supply by **~2x daily** (48.65 vs 24.70 units) | Critical |
| 2 | **$8M in lost revenue** from unmet demand vs $301K profit | Critical |
| 3 | Average daily loss of **$2.97K** compounds over time | High |
| 4 | Product IDs 21 & 22 were duplicates of Product 7 (corrected in SQL) | Data Quality |
| 5 | 20 product SKUs across electronics categories with varying demand | Portfolio Spread |

### Recommendations

1. **Increase safety stock levels** — With demand at 2x supply, increase minimum inventory thresholds by at least 50% for high-demand products.
2. **Prioritize high-revenue products** — Focus restocking on premium items (4K Smart TV at $499.99, VR Headset at $399.99) where each missed sale has maximum impact.
3. **Implement demand forecasting** — Use historical demand patterns to predict seasonal spikes and pre-position inventory accordingly.
4. **Address the $8M revenue gap** — Even capturing 25% of unmet demand would add $2M in revenue, far exceeding current total profit.
5. **Automate reorder triggers** — Set up automated procurement when availability drops below the daily demand threshold.

---

## 🛠️ SQL Pipeline

The SQL script handles the complete data pipeline:

```sql
-- Data Quality: Check for missing dates
SELECT DISTINCT Order_Date_DD_MM_YYYY
FROM [dbo].[Prod+Env+Inventory+Dataset]
WHERE Order_Date_DD_MM_YYYY IS NULL OR Order_Date_DD_MM_YYYY = '';

-- Data Correction: Standardize duplicate Product IDs
UPDATE [dbo].[Prod+Env+Inventory+Dataset]
SET Product_ID = 7 WHERE Product_ID IN (21, 22);

-- Data Consolidation: Join inventory with product details
SELECT * INTO new_table FROM (
    SELECT a.Order_Date_DD_MM_YYYY, a.Product_ID, a.Availability,
           a.Demand, b.Product_Name, b.Unit_Price
    FROM [dbo].[Prod+Env+Inventory+Dataset] AS a
    LEFT JOIN [dbo].[Products+(1)] AS b ON a.Product_ID = b.Product_ID
) x;
```

**Pipeline Steps:**
1. Create databases (test_env → PROD)
2. Data quality checks (null dates, duplicate IDs)
3. Data correction (standardize Product IDs 21, 22 → 7)
4. JOIN inventory with product catalog (name + price)
5. Export consolidated table for Power BI

---

## 📊 Data Summary

| Attribute | Detail |
|:----------|:-------|
| **Records** | 500+ inventory transactions |
| **Time Period** | 2021–2026 |
| **Products** | 20 consumer electronics SKUs |
| **Price Range** | $12.99 (Phone Case) – $499.99 (4K Smart TV) |
| **Variables** | Order Date, Product ID, Availability, Demand, Product Name, Unit Price |
| **Environments** | Test (100 records) + Production (400+ records) |

### Product Catalog

| Product | Price | Product | Price |
|:--------|------:|:--------|------:|
| Wireless Mouse | $15.99 | Noise-Canceling Headphones | $89.99 |
| Bluetooth Headphones | $39.99 | Electric Toothbrush | $49.99 |
| 4K Smart TV | $499.99 | Air Purifier | $119.99 |
| Portable Charger | $25.49 | Coffee Maker | $59.99 |
| Gaming Keyboard | $79.99 | LED Desk Lamp | $18.99 |
| Laptop Stand | $29.99 | Wireless Charger | $22.99 |
| Phone Case | $12.99 | Action Camera | $169.99 |
| Digital Camera | $299.99 | VR Headset | $399.99 |
| Smartwatch | $199.99 | Bluetooth Speaker | $39.99 |
| Tablet | $249.99 | Smart Thermostat | $129.99 |

---

## 🏗️ Project Structure

```
PROD-Inventory-Analysis/
├── Excel/
│   ├── Prod+Env+Inventory+Dataset.csv    # Production inventory data (400+ records)
│   ├── Products.csv                       # Product catalog (20 SKUs)
│   ├── Products+(1).csv                   # Product catalog (duplicate)
│   └── Test+Environment+Inventory+Dataset.csv  # Test environment data (100 records)
├── Power BI/
│   └── PROD Power BI Report.pbix          # Interactive dashboard (2 pages)
├── Sql/
│   └── PROD.sql                           # Complete SQL pipeline
├── Screen-short/
│   ├── first-pic.png                      # Dashboard 1: Demand & Availability
│   └── second-pic.png                     # Dashboard 2: Profit & Loss
├── image/
│   ├── Page+1.png                         # Dashboard template page 1
│   └── Page+2.png                         # Dashboard template page 2
└── README.md
```

---

## 🚀 How to Use

1. **Clone the repository**
   ```bash
   git clone https://github.com/arunravichandran-DA/PROD-Inventory-Analysis.git
   ```
2. **Run the SQL script** — Execute `Sql/PROD.sql` in SQL Server Management Studio (SSMS) to set up databases and process data
3. **Open the dashboard** — Open `Power BI/PROD Power BI Report.pbix` in [Power BI Desktop](https://powerbi.microsoft.com/desktop/)
4. **Explore the data** — Use slicers and filters to interact with demand, availability, and loss metrics

---

## 🤝 Connect With Me

<p align="center">
  <a href="https://www.linkedin.com/in/arunravichandran-da/">
    <img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" />
  </a>
  <a href="mailto:mrcarun.ravi@gmail.com">
    <img src="https://img.shields.io/badge/Gmail-EA4335?style=for-the-badge&logo=gmail&logoColor=white" />
  </a>
  <a href="https://github.com/arunravichandran-DA">
    <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" />
  </a>
</p>

---

<p align="center">
  <img src="https://img.shields.io/badge/⭐%20Star%20this%20repo%20if%20you%20found%20it%20useful!-F2C811?style=for-the-badge" />
</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=12,14,20&height=100&section=footer"/>
