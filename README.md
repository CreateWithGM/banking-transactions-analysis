# 🏦 Banking SQL Analytics Project: **`banking-sql-project`**

This repository contains a **mini analytics vault** for a retail bank, designed to help understand customer activity, product mix, fraud signals, and loan risk. It utilizes a synthetic, yet realistic, dataset (2025-YTD) and a pre-built SQLite database to demonstrate key SQL analytics and reporting concepts.

---

## 📁 Project Setup & Structure

The project is structured to separate raw data, the database, SQL queries, analytical notebooks, and final charts.
banking-sql-project/
├─ data/<br>
│  ├─ branches.csv <br>
│  ├─ customers.csv <br>
│  ├─ accounts.csv<br>
│  ├─ merchants.csv<br>
│  ├─ transactions.csv<br>
│  ├─ loans.csv<br>
│  └─ loan_payments.csv<br>
├─ banking_demo.sqlite # The pre-built SQLite database file<br>
├─ sql_kpis.sql # Contains the core SQL queries for KPIs<br>
├─ notebooks/<br>
│  └─ explore_kpis.ipynb        # Placeholder notebook for Python/Pandas analysis<br>
├─ charts/<br>
│  ├─ daily_txn_volume.png<br>
│  ├─ cc_spend_by_category.png<br>
│  └─ loan_payments_trend.png<br>
└─ README.md<br>

---

## 🧩 Data Model (7 Tables)

| Table | Description |
|--------|--------------|
| **branches** | Branch-level info (region, city, opened_date) |
| **customers** | Customer demographics, KYC level, risk score |
| **accounts** | Account types, balances, interest rates |
| **merchants** | Merchant directory by category |
| **transactions** | All transactions with fraud/international flags |
| **loans** | Loan portfolio with product type & status |
| **loan_payments** | Payment history by loan_id |

---

## 🧠 Pre-Built Database Views (in `banking_demo.sqlite`)

| View | Description |
|------|--------------|
| `v_txn_daily` | Daily txn count, debit/credit volume, fraud count |
| `v_region_product_mix` | Product mix & balances by region |
| `v_cc_spend_by_category` | Daily credit card spend by merchant category |
| `v_loan_status` | Loan counts & principal by status |
| `v_payments_monthly` | Monthly loan payment totals |

---

## 🧮 Core KPIs (Run via `sql_kpis.sql`)

Open the database in **DB Browser for SQLite** (or `sqlite3` terminal) and execute queries from `sql_kpis.sql`.  
These queries cover:

- **Daily Activity & Fraud Rate**  
- **Top Merchants by Credit Card Spend**  
- **Customer Profitability Proxy**  
- **AML Cash Structuring Pattern Detection**  
- **Regional Product Mix**  
- **NPL Ratio & Delinquency Buckets**  
- **Monthly Payments Trend**

Each query is self-contained and can be run independently.

> 💡 *Tip:* You can load `banking_demo.sqlite` into Python or Power BI if you prefer richer visuals.

---

## 📊 Visualizations

All visuals are stored in `/charts` and referenced here:

| Chart | Description |
|--------|--------------|
| ![Daily Txn Volume](charts/daily_txn_volume.png) | **Daily Transaction Volume** |
| ![Credit Card Spend by Category](charts/cc_spend_by_category.png) | **Credit Card Spend by Category** |
| ![Loan Payments Trend](charts/loan_payments_trend.png) | **Monthly Loan Payments Trend** |

---

## 🧪 Jupyter Notebook

The notebook [`notebooks/explore_kpis.ipynb`](notebooks/explore_kpis.ipynb) shows examples of how to query the database, visualize KPIs, and extend analysis using Python (e.g., pandas, matplotlib, seaborn).

---

## 💡 Project Insights

- Mid-day peak in transaction volume; **e-commerce** drives high-value fraud flags.  
- **Spend concentration** by category — Online Retail & Travel dominate.  
- **Regional variation** in balances and product types.  
- **Loan delinquency distribution** visible via NPL and DPD buckets.  

---

## 🚀 How to Use / Reproduce

1. Clone or download this repo  
   ```bash
   git clone https://github.com/<your-username>/banking-sql-project.git
   cd banking-sql-project
---
🧱 Tech Stack

💠 Database: SQLite

💠 Query Language: SQL (Analytics Views + KPI Queries)

💠 Visualization: Python (matplotlib / seaborn)

💠 Notebook: Jupyter

💠 Version Control: GitHub

📌 Next Steps

➡️ Add more derived views for cohort analysis or churn prediction.

➡️ Build a Power BI / Tableau dashboard from CSV exports.

➡️ Integrate Python automation for KPI refresh.

---

## 📧 Author

# Yash Mahendra <br>
📍 Based in - Toronto 🍁 Canada 🍁 <br>
🔗 [LinkedIn](https://www.linkedin.com/in/yashmahendra1/) | [Github](https://github.com/yashmahendra98)

---
