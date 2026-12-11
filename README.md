# NZ Dairy Herd Health & Milk Quality Analytics

An end-to-end data analytics project simulating milk production, udder health monitoring, and economic impact assessment for a **150-cow pasture-based dairy herd** in New Zealand (*KiwiCross*, *Holstein-Friesian*, and *Jersey*).

![Dashboard Preview](powerbi/dashboard_preview.png)

## Project Overview & Domain Context
In New Zealand's pasture-based dairy industry (Fonterra / LIC framework), farm profitability is driven by **Milk Solids (kg MS = fat + protein)** and strict **Somatic Cell Count (SCC)** thresholds rather than raw liquid volume alone.

This project demonstrates how veterinary domain expertise combined with **Python, SQL, and Power BI** supports Milk Quality Advisory and Root Cause Analysis decisions:
- **Subclinical Mastitis Surveillance:** Flagging individual herd test records exceeding the **200,000 cells/mL** threshold.
- **Parity & Age Risk Profiling:** Quantifying how advancing lactation numbers (`1` to `6`) correlate with elevated SCC and clinical mastitis incidence.
- **Economic Loss Modeling (NZD):** Calculating both direct veterinary antibiotic costs and indirect revenue losses from **milk withholding periods** at a farmgate price of **$8.50 NZD/kg MS**.

---

## Tech Stack & Architecture
- **Python (`pandas`, `numpy`, `sqlite3`):** Synthetic dataset generation (`scripts/generate_dairy_data.py`), data quality auditing, missing-value imputation, and feature engineering (`scripts/clean_data.py`).
- **SQL (`SQLite`):** Relational star-schema querying (`sql/dairy_kpi_analysis.sql`) using `JOIN`, `LEFT JOIN`, and conditional `CASE WHEN` aggregations.
- **Power BI (`DAX` & `Power Query`):** Interactive executive dashboard (`powerbi/dairy_herd_dashboard.pbix`) featuring custom DAX measures and breed/parity filtering.

---

## Key Analytical Findings
* **Herd Performance:** Across 1,800 bi-weekly herd test records, the herd averaged **1.94 kg MS/cow/day** and **123,680 cells/mL** SCC. *KiwiCross* cows led daily solids efficiency (**1.95 kg MS/day**), outperforming higher-volume *Holstein-Friesian* cows (**1.94 kg MS/day** at 25.52 L/day).
* **Subclinical Risk & Parity:** **12.22%** of all milk test records fell into the *Subclinical Risk* tier (`>200,000 SCC`). Mean SCC rose steadily from **98,518 cells/mL** in 1st-lactation heifers to **214,435 cells/mL** in 6th-lactation cows.
* **Financial Impact of Mastitis:** **74 clinical mastitis events** generated **$8,550 NZD** in combined treatment and discarded milk losses, with milk withholding accounting for the majority of total economic loss.

---

## Repository Structure
```text
├── data/
│   ├── cows_raw.csv                 # Master herd demographics (150 cows)
│   ├── milk_records_raw.csv         # Raw bi-weekly milk & sensor records
│   ├── milk_records_clean.csv       # Cleaned dataset (0 nulls + engineered KPIs)
│   ├── health_events_raw.csv        # Clinical mastitis treatments & withholding days
│   └── nz_dairy_herd.db             # Relational SQLite database
├── scripts/
│   ├── generate_dairy_data.py       # Synthetic NZ dairy herd data generator
│   └── clean_data.py                # Auditing, imputation & feature engineering
├── sql/
│   └── dairy_kpi_analysis.sql       # Breed, parity & NZD economic loss queries
├── powerbi/
│   ├── dairy_herd_dashboard.pbix    # Interactive Power BI report
│   └── dashboard_preview.png        # Executive dashboard screenshot
└── README.md