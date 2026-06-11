# 📊 NovaMart Retail — Sales Performance Analysis 2025

![Project Status](https://img.shields.io/badge/Status-Completed-green)
![Tools](https://img.shields.io/badge/Tools-SQL%20%7C%20Excel%20%7C%20Power%20BI-blue)
![Domain](https://img.shields.io/badge/Domain-Sales%20Analytics-orange)
![Records](https://img.shields.io/badge/Dataset-1%2C500%20rows-lightgrey)

> **A full-cycle data analytics project diagnosing a 32% Q3 revenue shortfall at a fictional retail company — from raw SQL investigation to an executive Power BI dashboard.**

---

## 📌 Table of Contents

- [Business Background](#-business-background)
- [Problem Statement](#-problem-statement)
- [Stakeholder Questions](#-stakeholder-questions)
- [Dataset](#-dataset)
- [Project Workflow](#-project-workflow)
- [Key Findings](#-key-findings)
- [Tools & Skills Used](#-tools--skills-used)
- [Project Structure](#-project-structure)
- [Dashboard Preview](#-dashboard-preview)
- [How to Run](#-how-to-run)
- [Recommendations](#-recommendations)
- [Author](#-author)

---

## 🏢 Business Background

**NovaMart Retail** is a mid-size B2C consumer goods company operating across four regions in India — North, South, East, and West. They sell five product categories through a direct sales team of 12 representatives.

It is **October 2026**. The Sales Head has called an urgent review after Q3 2025 numbers showed a significant shortfall. The data team has been handed the full transaction dataset (Jan–Sep 2025) and asked to produce a complete diagnostic report.

**I was assigned as the Data Analyst on this project.**

---

## ❓ Problem Statement

> _"We missed our Q3 2025 revenue target by a significant margin. We need to understand where it went wrong — by region, by rep, and by product — and whether we can still recover in Q4."_
>
> — Sales Head, NovaMart Retail

---

## 🙋 Stakeholder Questions

| #   | Asked By                | Question                                                     |
| --- | ----------------------- | ------------------------------------------------------------ |
| 1   | Sales Head              | Which months were worst and by exactly how much did we miss? |
| 2   | Sales Head              | Is this company-wide or specific to certain regions?         |
| 3   | Regional Manager (West) | Is West truly underperforming or is it a product mix issue?  |
| 4   | HR / Sales Head         | Which reps are consistently underdelivering?                 |
| 5   | Category Manager        | Which product categories held up in Q3 and which collapsed?  |
| 6   | Finance Head            | What is the exact revenue gap vs target by region and month? |
| 7   | Sales Head              | Are returns spiking in Q3 and eating into revenue?           |
| 8   | CEO                     | Can we still hit the annual target? What does Q4 look like?  |

---

## 📁 Dataset

**File:** `data/novamart_sales_2025.csv`
**Period:** 01 January 2025 – 30 September 2025
**Rows:** 1,500 orders | **Columns:** 13

| Column             | Type    | Description                                |
| ------------------ | ------- | ------------------------------------------ |
| `order_id`         | VARCHAR | Unique order identifier (ORD1001 onwards)  |
| `order_date`       | DATE    | Transaction date (YYYY-MM-DD)              |
| `region`           | VARCHAR | North / South / East / West                |
| `state`            | VARCHAR | Indian state of the customer               |
| `sales_rep`        | VARCHAR | Name of the sales representative           |
| `product_category` | VARCHAR | One of 5 product categories                |
| `product_name`     | VARCHAR | Specific product sold                      |
| `units_sold`       | INT     | Number of units in the order               |
| `unit_price`       | DECIMAL | Price per unit in INR                      |
| `discount_pct`     | INT     | Discount applied: 0 / 5 / 10 / 15 / 20%    |
| `revenue`          | DECIMAL | Actual revenue earned after discount       |
| `target_revenue`   | DECIMAL | Expected revenue (pre-seasonal adjustment) |
| `returns`          | TINYINT | 1 = returned, 0 = not returned             |

---

## 🔄 Project Workflow

```
Raw Data (CSV)
     │
     ▼
Phase 1 — SQL Analysis (MySQL)
  └── 16 queries across 8 sections
  └── Answers all stakeholder questions
     │
     ▼
Phase 2 — Excel / Google Sheets
  └── Monthly tracker with live formulas
  └── Regional & rep pivot tables
  └── Q4 forecast model (assumption-driven)
     │
     ▼
Phase 3 — Power BI Dashboard
  └── 13 DAX measures
  └── 1-page executive dashboard
  └── Region & Quarter slicers for drill-down
```

---

## 🔍 Key Findings

### 1. Q3 Was a Crisis Quarter

- Q3 2025 revenue: **₹42.4L** against a target of **₹62.7L**
- That is a **–32.4% shortfall** — the company earned only 67.6% of what it should have
- Q1 and Q2 were both healthy at ~₹62–63L, confirming this was not a full-year problem

### 2. West Region Was the Biggest Culprit

- West had the lowest Q3 achievement % of all four regions
- West underperformed both on revenue AND had a higher return rate in Q3
- North was the only region that consistently outperformed — a model for others to follow

### 3. Returns Spiked in Q3

- Q3 return rate was noticeably higher than Q1 and Q2
- Returns compound the revenue loss — not only was less being sold, more was coming back
- Electronics and Home & Kitchen had the highest return rates in the West region

### 4. 3 Sales Reps Responsible for Most of the Gap

- The bottom 3 reps by achievement % were all from the West and South regions
- These reps also used the highest average discounts — suggesting demand issues, not pricing
- Top performers were concentrated in North region

### 5. Electronics and Home & Kitchen Dropped Most in Q3

- High-ticket categories were hit hardest — consistent with consumer spending pullback
- Sports and Personal Care held relatively steady
- Category Manager should prioritise Electronics promotions heading into Q4 festive season

### 6. Q4 Forecast — Partial Recovery Expected

- Based on Q1/Q2 averages and an 85% festive-season recovery factor
- Projected full-year revenue will likely fall **short of annual target**
- North region and Electronics category are the best levers for Q4 recovery

---

## 🛠 Tools & Skills Used

### SQL / MySQL

- `GROUP BY`, `ORDER BY`, `WHERE` with date filters
- `CASE WHEN` for custom groupings (quarters)
- Window functions — `SUM() OVER (PARTITION BY ... ORDER BY ...)`
- Conditional aggregation — `SUM(CASE WHEN ... THEN revenue END)`
- `UNION ALL` for combined result sets
- `DIVIDE`, `ROUND`, `LPAD`, date functions

### Excel / Google Sheets

- Multi-sheet workbook design (6 sheets)
- Live formulas — `IFERROR`, `SUM`, dynamic cell references
- ₹ currency number formatting
- Clustered bar chart and line chart
- Assumption-driven Q4 forecast model with yellow input cells
- Conditional font colouring (red/green based on performance)

### Power BI (DAX)

- `CALCULATE()` — filter context override
- `DIVIDE()` — safe division
- `VAR` — variables for readable complex logic
- `COUNTROWS()` — dynamic row count
- `FORMAT()` — text formatting for dynamic subtitles
- `CALENDAR()` — dedicated date table
- `IN {}` operator for multi-value filtering
- Region + Quarter slicers for interactive drill-down
- 13 measures across 4 logical groups

---

## 📂 Project Structure

```
project1-sales-analytics/
│
├── data/
│   └── novamart_sales_2025.csv          ← raw dataset (1,500 rows)
│
├── sql/
│   └── novamart_analysis.sql            ← 16 queries, 8 sections
│
├── excel/
│   └── novamart_excel_analysis.xlsx     ← 6-sheet workbook, 132 formulas
│
├── powerbi/
│   └── novamart_dashboard.pbix          ← executive dashboard, 13 DAX measures
│
├── screenshots/
│   └── dashboard_screenshot.png         ← Power BI dashboard preview
│
└── README.md                            ← you are here
```

---

## 📸 Dashboard Preview

![NovaMart Dashboard](screenshots/dashboard_screenshot.png)

```

**Dashboard features:**
- 6 KPI cards — Total Revenue, Target, Q3 Achievement %, Return Rate, Q3 vs Q2 Change %, Top Region
- Monthly bar chart — Actual vs Target (Jan–Sep 2025)
- Donut chart — Revenue share by region
- Horizontal bar chart — Sales rep achievement % with 100% target line
- Region slicer + Quarter slicer for real-time filtering
- Dynamic subtitle that updates when slicers are applied

---

## ▶ How to Run

### SQL
1. Open **MySQL Workbench** or **DBeaver**
2. Create a new database: `CREATE DATABASE novamart;`
3. Run `sql/novamart_analysis.sql` — the script creates the table, import the CSV via the Table Data Import Wizard, then run all queries section by section

### Excel
1. Open `excel/novamart_excel_analysis.xlsx` in Microsoft Excel or Google Sheets
2. All formulas are live — no setup needed
3. The Forecast Model sheet has yellow input cells you can modify to test different Q4 scenarios

### Power BI
1. Open `powerbi/novamart_dashboard.pbix` in **Power BI Desktop** (free download)
2. If prompted to refresh data, update the CSV path to your local `data/` folder
3. Use the Region and Quarter slicers to explore the data interactively

---

## 💡 Recommendations

Based on the analysis, here is what I would recommend to NovaMart leadership:

| Priority | Action | Owner | Timeline |
|---|---|---|---|
| 🔴 High | Launch targeted Q4 promotion for Electronics in West region | Category Manager | Immediate |
| 🔴 High | Review and support bottom 3 reps — retraining or territory reassignment | Sales Head / HR | October 2025 |
| 🟡 Medium | Investigate root cause of Q3 return spike in West — product quality or delivery issue? | Operations | November 2025 |
| 🟡 Medium | Replicate North region's playbook in South and East for Q4 | Regional Managers | October 2025 |
| 🟢 Low | Set more granular monthly targets per rep (not just region-level) for 2026 planning | Finance / Sales Head | December 2025 |

---

## 👤 Author

**Vijay**
BCA Graduate | Aspiring Data Analyst

📧 vjv241620@gmail.com
🔗 [LinkedIn](https://linkedin.com/in/vijay-vj-286b84386)
🌐 [Portfolio](https://vijay543vj.github.io)
💻 [GitHub](https://github.com/vijay543vj)

---


⭐ *If you found this project useful, consider giving it a star on GitHub!*
```
