# HR Workforce Analytics Dashboard

An interactive Power BI dashboard analyzing employee headcount, attrition trends, and salary budget scenarios, built on a SQL-modeled data pipeline with live MySQL connectivity.

## Overview

This project simulates a 24-month HR workforce dataset (Jan 2024 – Dec 2025) built from the [IBM HR Analytics Employee Attrition dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset), and extends it with a time dimension to support real time-intelligence analysis — something the original static dataset does not provide.

**Note on the data:** the original dataset is a single-point-in-time snapshot (it records *whether* an employee left, not *when*). To enable monthly trend analysis, exit months were randomly simulated within the 24-month window using SQL. This means absolute monthly figures are synthetic, but the data model, SQL logic, and DAX calculations reflect real, production-style techniques used in workforce analytics.

## What this project demonstrates

- **SQL data modeling:** recursive CTEs for calendar generation, CASE-based status logic, CROSS JOIN to build a monthly fact table (32,500+ rows) from a flat employee dataset
- **Live database connection:** Power BI connects directly to MySQL (not CSV import), reflecting a real analyst workflow
- **Data modeling in Power BI:** star-schema style relationship between a fact table (`monthly_headcount`) and a date dimension table (`date_dim`)
- **DAX measures:** CALCULATE with filter context, SAMEPERIODLASTYEAR (year-over-year comparisons), SUMX for row-by-row calculations, DIVIDE for safe division
- **What-if parameter:** an interactive slider simulating the budget impact of a salary increase (0–20%)
- **Drill-through:** a hidden detail page showing department-level KPIs, accessible by right-clicking any department value

## Dashboard pages

**1. Overview** — active headcount trend, attrition rate, total departures, department filter

**2. Attrition Trends (YoY)** — year-over-year attrition comparison by month, with department and job role filters

**3. Salary Increase Simulation** — interactive what-if slider projecting salary budget impact, broken down by department

**4. Department Details** (drill-through) — active headcount, attrition rate, and average salary for a selected department

## Tech stack

- **MySQL Workbench** — data modeling, transformation, calendar/fact table generation
- **Power BI Desktop** — data modeling, DAX measures, dashboard design
- **DAX** — CALCULATE, SAMEPERIODLASTYEAR, SUMX, DIVIDE, FILTER, ALL

## Repository structure

```
hr-workforce-analytics-powerbi/
├── README.md
├── sql/
│   └── create_hr_workforce_model.sql
└── screenshots/
    ├── overview.png
    ├── attrition_trends.png
    ├── salary_simulation.png
    └── department_details.png
```

## Screenshots

### Overview
![Overview](screenshots/overview.png)

### Attrition Trends — Year over Year
![Attrition Trends](screenshots/attrition_trends.png)

### Salary Increase Simulation
![Salary Simulation](screenshots/salary_simulation.png)

### Department Details (Drill-through)
![Department Details](screenshots/department_details.png)

## Author

Joana — Data Analyst, focused on HR & Workforce Analytics
