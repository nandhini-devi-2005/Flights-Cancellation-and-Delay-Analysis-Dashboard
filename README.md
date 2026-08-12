# ✈️ Airport & Flight Delay Analytics Dashboard

An end-to-end **Data Analytics project** analyzing **5.8 million+ U.S. domestic flight records from 2015** to understand flight delays, cancellations, airline performance, airport-level patterns, routes, and the major causes behind delays.

The project follows a complete analytics workflow:

**Raw Data → Python Data Cleaning → MySQL Data Analysis → Power BI Dashboard → Business Insights**

---

## 📌 Project Overview

Flight delays and cancellations can create significant operational, financial, and customer-service challenges for airlines and airports.

However, simply knowing that a flight was delayed is not enough. Businesses need to understand:

* Which airlines experience the highest delays?
* Which airports and routes are most affected?
* When are delays most likely to occur?
* What are the major causes of delays?
* Which routes have a high cancellation risk?
* How do weather, airline operations, security, and air-traffic-system issues contribute to delays?

This project transforms a large and complex flight dataset into an interactive **Power BI dashboard** that helps answer these questions.

---

## 🎯 Problem Statement

Airlines and airports generate huge volumes of operational data, but converting this data into actionable insights can be challenging.

Flight delays and cancellations can result from multiple factors, including:

* Weather conditions
* Airline operational issues
* Air traffic system congestion
* Security issues
* Late arrival of previous aircraft

The objective of this project is to analyze these factors and identify **where, when, and why flight delays and cancellations occur**.

> **The goal is to transform millions of flight records into meaningful insights that can support better operational planning and decision-making.**

---

## 📊 Dataset

The analysis uses a dataset containing approximately **5.8 million U.S. domestic flight records from 2015**.

The dataset contains information related to:

* Flight date
* Airline
* Flight number
* Origin airport
* Destination airport
* Scheduled departure and arrival
* Actual departure and arrival delays
* Scheduled flight duration
* Distance
* Cancellation status
* Cancellation reason
* Delay causes

### Major Delay Categories

The dataset provides a detailed breakdown of delays, including:

| Delay Category      | Description                                                |
| ------------------- | ---------------------------------------------------------- |
| Airline Delay       | Delays caused by airline operations                        |
| Weather Delay       | Delays caused by weather conditions                        |
| NAS Delay           | National Airspace System / air traffic delays              |
| Security Delay      | Delays caused by security-related issues                   |
| Late Aircraft Delay | Delays caused by the late arrival of the previous aircraft |

---

## 🛠️ Tools & Technologies

| Tool           | Purpose                                   |
| -------------- | ----------------------------------------- |
| 🐍 Python      | Data cleaning and preprocessing           |
| 🗄️ MySQL      | Data storage and SQL analysis             |
| 📊 Power BI    | Interactive dashboard and visualization   |
| 🔧 Power Query | Data transformation                       |
| 📈 DAX         | Measures and calculated metrics           |
| 🐙 GitHub      | Project documentation and version control |

---

## 🔄 Project Workflow

```text
Raw Flight Dataset
        ↓
Data Exploration
        ↓
Python Data Cleaning
        ↓
Cleaned Dataset
        ↓
MySQL Database
        ↓
SQL Analysis
        ↓
Power BI
        ↓
Interactive Dashboard
        ↓
Business Insights
```

---

## 🐍 Phase 1 — Data Cleaning with Python

Python was used to inspect, clean, and prepare the raw flight data before analysis.

### Key Data Preparation Steps

* Loaded the raw CSV dataset
* Inspected dataset structure
* Checked missing values
* Identified duplicate records
* Handled inconsistent values
* Converted columns to appropriate data types
* Investigated cancellation and delay records
* Created cleaned datasets for analysis
* Exported the processed data for SQL analysis

### Example Python Libraries

```python
import pandas as pd
import numpy as np
```

---

## 🗄️ Phase 2 — SQL Analysis with MySQL

The cleaned data was loaded into **MySQL** for structured analysis.

SQL was used to answer business questions such as:

* Which airlines have the highest delay rates?
* Which airports experience the most delays?
* Which routes have the highest cancellation rates?
* What are the most common causes of delays?
* How do delays vary by month?
* What time of day has the highest delay risk?
* Which airlines have the best on-time performance?

### SQL Concepts Used

* `SELECT`
* `WHERE`
* `GROUP BY`
* `HAVING`
* `ORDER BY`
* Aggregate Functions
* `CASE`
* `JOIN`
* Subqueries
* Common Table Expressions
* Window Functions

---

## 📊 Phase 3 — Power BI Dashboard

The final analysis was transformed into an interactive **Power BI dashboard**.

### Key KPIs

The dashboard provides an overview of:

* ✈️ Total Flights
* ⏱️ Delayed Flights
* ❌ Cancelled Flights
* 📈 Delay Rate
* 📉 Cancellation Rate
* 🕐 Average Departure Delay
* 🕐 Average Arrival Delay

---

## 📈 Dashboard Analysis

### 1. Airline Performance

Compare airlines based on:

* Total flights
* Delay rate
* Cancellation rate
* Average delay
* On-time performance

This helps identify airlines with relatively strong or weak operational performance.

### 2. Airport & Route Analysis

Analyze flight performance across:

* Origin airports
* Destination airports
* Flight routes

This helps identify airports and routes where operational issues occur more frequently.

### 3. Delay Cause Analysis

Understand the contribution of different delay categories:

* Airline
* Weather
* NAS
* Security
* Late Aircraft

This provides deeper insight into whether delays are primarily caused by **controllable operational factors or external factors**.

### 4. Time-Based Analysis

Analyze delays and cancellations across:

* Month
* Day of week
* Hour of day

This helps identify high-risk periods and recurring seasonal patterns.

### 5. Cancellation Analysis

Analyze:

* Cancellation rate
* Cancellation reasons
* Airline cancellation performance
* Airport-level cancellation patterns
* Route-level cancellation risk

---

## 💡 Key Business Questions

| Business Question                                 | Dashboard Insight             | Potential Decision                      |
| ------------------------------------------------- | ----------------------------- | --------------------------------------- |
| Which airlines have the worst delay performance?  | Airline delay-rate comparison | Airline performance benchmarking        |
| Which airports are most affected?                 | Airport-level delay analysis  | Operational resource planning           |
| Which routes have higher cancellation risk?       | Route cancellation analysis   | Scheduling and buffer planning          |
| What causes most delays?                          | Delay-cause breakdown         | Identify operational improvement areas  |
| When are delays most frequent?                    | Hour/day/month trends         | Staffing and capacity planning          |
| How significant are weather-related delays?       | Weather delay analysis        | Improve contingency planning            |
| Are delays mainly airline-controlled or external? | Cause classification          | Accountability and operational strategy |

---

## 🎯 Business Impact

The dashboard can help aviation stakeholders:

### ✈️ Airline Operations Teams

Identify recurring operational problems and high-risk routes.

### 🏢 Airport Operations Teams

Understand airport-level congestion and delay patterns to support resource planning.

### 👥 Passengers

Identify airlines, routes, and time periods with comparatively higher delay or cancellation risk.

### 📅 Scheduling Teams

Use historical patterns to understand when additional scheduling buffers may be required.

### 📊 Business Analysts

Convert large-scale operational data into decision-ready insights.

---

## 🔍 Important Analytical Perspective

One of the key objectives of this project is to go beyond simply asking:

> **"Was the flight delayed?"**

Instead, the analysis asks:

> **"Why was the flight delayed, where did it happen, when did it happen, and which airlines or routes were most affected?"**

This makes the project more useful from an **operational analytics perspective**.

---

## 📁 Project Structure

```text
Airport-Flight-Delay-Analysis/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── python/
│   └── flight_data_cleaning.ipynb
│
├── sql/
│   ├── data_loading.sql
│   └── flight_analysis.sql
│
├── powerbi/
│   └── Flight_Delay_Cancellation_Analysis.pbix
│
├── dashboard/
│   └── dashboard_preview.png
│
└── README.md
```

> **Note:** Large raw datasets are not included in this repository because of GitHub file-size limitations. Dataset source information can be provided separately.

---

## 📌 Key Metrics

The analysis focuses on metrics such as:

```text
Total Flights
Delayed Flights
Cancelled Flights
Delay Rate
Cancellation Rate
Average Departure Delay
Average Arrival Delay
Total Delay Minutes
Average Delay Minutes
Airline Delay Rate
Airport Delay Rate
Route Cancellation Rate
```

---

## 📸 Dashboard Preview

Add your Power BI dashboard screenshot here:

```markdown
![Flight Delay & Cancellation Dashboard](dashboard/dashboard_preview.png)
```

---

## 🚀 How to Reproduce the Project

### Step 1 — Obtain the Dataset

Download the flight dataset and place the raw files inside:

```text
data/raw/
```

### Step 2 — Run Python Data Cleaning

Open the Jupyter Notebook:

```text
python/flight_data_cleaning.ipynb
```

Run the data-cleaning and preprocessing steps.

### Step 3 — Load Data into MySQL

Create the required database and tables using:

```text
sql/data_loading.sql
```

Load the cleaned dataset into MySQL.

### Step 4 — Run SQL Analysis

Execute:

```text
sql/flight_analysis.sql
```

to generate the required analytical results.

### Step 5 — Open Power BI

Open:

```text
powerbi/Flight_Delay_Cancellation_Analysis.pbix
```

Connect Power BI to the cleaned/analytical data and explore the dashboard.

---

## 📚 Skills Demonstrated

This project demonstrates practical experience in:

* Data Cleaning
* Exploratory Data Analysis
* Python
* Pandas
* NumPy
* SQL
* MySQL
* Data Transformation
* Power Query
* DAX
* Data Visualization
* Dashboard Design
* KPI Development
* Business Intelligence
* Business Problem Solving
* Data Storytelling

---

## 🌟 Project Highlights

* Analyzed **5.8M+ flight records**
* Built an end-to-end analytics pipeline
* Used Python for data preparation
* Used MySQL for structured business analysis
* Built an interactive Power BI dashboard
* Analyzed both **delays and cancellations**
* Investigated the **causes behind delays**
* Performed airline, airport, route, and time-based analysis
* Converted raw operational data into business insights
## 📂 Project Files & Dataset

Due to GitHub file-size limitations, the complete project files and large datasets are hosted separately.

### ✈️ Flight Delay & Cancellation Analysis

The complete project folder, including the **full dataset, Power BI file, cleaned data, and supporting files**, is available here:

👉 **[Access Complete Project Files – Google Drive](https://drive.google.com/drive/folders/1BB5xx6R5o2lhRa0kcPQfnsbyF8f0sYjZ?usp=sharing)**

The GitHub repository contains the project documentation, SQL queries, Python notebooks, dashboard preview, and other supporting files.

> **Note:** The complete dataset contains **5.8M+ flight records**, so the raw dataset and large Power BI files are hosted externally rather than directly in this repository.

---
