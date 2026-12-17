<div align="center">

# 📉 Turning Losses into Loyalty — Customer Churn Analysis
### *SQL + Excel Project for Analyzing Churn Risk in Fitness & Wellness Subscriptions*

[![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Excel](https://img.shields.io/badge/Excel-Dashboard-217346?style=for-the-badge)](https://www.microsoft.com/microsoft-365/excel)
[![Dataset](https://img.shields.io/badge/Dataset-100%20Records-FF6F00?style=for-the-badge)](#-dataset)
[![Queries](https://img.shields.io/badge/Reports-7%20SQL%20Queries-9C27B0?style=for-the-badge)](#-analysis-queries)

<br/>

> *"Keeping a customer starts with noticing when they begin to drift away."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [🗂️ Dataset](#️-dataset)
- [🚀 How to Run](#-how-to-run)
- [🧾 Code Explanation](#-code-explanation)
- [🧠 Analysis Queries](#-analysis-queries)
- [🖥️ Sample Output](#️-sample-output)
- [📊 Excel Dashboard](#-excel-dashboard)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [💡 Business Suggestions](#-business-suggestions)
- [🏆 Advantages](#-advantages)
- [⚠️ Known Issues](#️-known-issues)
- [📄 License](#-license)
- [👤 Author](#-author)
- [🙏 Acknowledgements](#-acknowledgements)

---

## 📌 Overview

**Turning Losses into Loyalty** is a data analysis project that studies customer churn in a subscription-based fitness and wellness service. It stores 100 customer records in a MySQL table, answers business questions with SQL, and presents the results in an Excel dashboard.

This project is designed to:
- Design a table with `PRIMARY KEY`, `NOT NULL` and `CHECK` constraints
- Use `CASE`, `GROUP BY` and aggregate functions (`COUNT`, `SUM`, `AVG`)
- Work with dates using `DATEDIFF`, `DATE_SUB` and `CURDATE`
- Turn query results into charts, insights and retention suggestions

> **Note:** The dataset is synthetic and was generated for practice. The findings describe these 100 sample records, not a real company.

---

## 🎯 Problem Statement

> **Objective:** Find out which subscribers are leaving, which groups are most at risk, and what actions could help retain them.

| ❓ Question | 🔍 Answered By |
|------------|----------------|
| How many customers are active or churned per plan? | Query 1 |
| How satisfied are customers by plan and gender? | Query 2 |
| Who has low usage and low feedback? | Query 3 |
| Who has been inactive for more than 60 days? | Query 4 |
| What is the churn rate per plan? | Query 5 |
| Who are the longest-standing subscribers? | Query 6 |
| Which age group churns most? | Query 7 |

---

## ✨ Key Features

| Feature | Description |
|---------|-------------|
| 🗄️ **Constrained Schema** | Validates age (18–100), feedback score (1–10) and churn flag (0/1) |
| 📥 **Sample Data** | 100 customer records, also available as CSV |
| 📊 **Churn Reports** | Churn by subscription type and age group |
| 🚨 **Risk Detection** | Flags low-engagement and inactive customers |
| 📈 **Dashboard** | 4 KPI cards and 4 chart types in Excel |
| 📝 **Summary Report** | Key insights and business suggestions in plain text |

---

## 🏗️ Project Structure

```
📦 churn-analysis/
│
├── 📄 ChurnAnalysis.sql            ← Schema, data, queries and their outputs
├── 📄 CustomerSubscriptions.csv    ← Dataset (100 records)
├── 📊 ChurnDashboard.xlsx          ← Dataset sheet + Dashboard sheet
├── 📄 ChurnSummary.txt             ← Insights and suggestions
└── 📄 README.md                    ← Project documentation
```

---

## 🔄 Project Workflow

```
┌──────────────────────────────┐
│   Customer Dataset (CSV)     │  ← 100 records, 11 columns
└─────────────┬────────────────┘
              ▼
┌──────────────────────────────┐
│   Create Database & Table    │  ← CustomerID (PK), CHECK rules
└─────────────┬────────────────┘
              ▼
┌──────────────────────────────┐
│   Insert Records             │
└─────────────┬────────────────┘
              ▼
┌──────────────────────────────┐
│   Run Analysis Queries       │  ← 7 reports
└─────────────┬────────────────┘
              ▼
┌──────────────────────────────┐
│   Build Excel Dashboard      │  ← KPIs + charts
└─────────────┬────────────────┘
              ▼
     Insights & Suggestions ✅
```

---

## 🗂️ Dataset

| Column | Type | Description |
|--------|------|-------------|
| `CustomerID` | VARCHAR(20) | Unique ID (CUST001–CUST100) |
| `Name` | VARCHAR(100) | Customer name |
| `Age` | INT | Age in years |
| `Gender` | VARCHAR(10) | Male, Female or Other |
| `SubscriptionType` | VARCHAR(20) | Monthly, Quarterly or Yearly |
| `SubscriptionDate` | DATE | Start date of the subscription |
| `LastLoginDate` | DATE | Most recent login |
| `TotalSessions` | INT | Number of sessions |
| `FeedbackScore` | INT | Rating from 1 to 10 |
| `IsChurned` | TINYINT(1) | 1 = churned, 0 = active |
| `AgeGroup` | VARCHAR(10) | 18-25, 26-35, 36-45, 46-55, 56+ |

---

## 🚀 How to Run

1. Open `ChurnAnalysis.sql` in MySQL Workbench or the MySQL command line.
2. Comment out or remove the result tables (lines starting with `+` or `|`). See [Known Issues](#️-known-issues).
3. Run the script. CHECK constraints are enforced from MySQL 8.0.16.
4. Open `ChurnDashboard.xlsx` in Microsoft Excel to view the dashboard.

---

## 🧾 Code Explanation

### 📝 1. Database and Table

```sql
CREATE DATABASE CustomerSubscriptionsDB;
USE CustomerSubscriptionsDB;

CREATE TABLE CustomerSubscriptionsDB (
  CustomerID VARCHAR(20) PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Age INT NOT NULL,
  Gender VARCHAR(10) NOT NULL,
  SubscriptionType VARCHAR(20) NOT NULL,
  SubscriptionDate DATE NOT NULL,
  LastLoginDate DATE NOT NULL,
  TotalSessions INT NOT NULL,
  FeedbackScore INT NOT NULL,
  IsChurned TINYINT(1) NOT NULL,
  AgeGroup VARCHAR(10) NOT NULL,
  CHECK (Age BETWEEN 18 AND 100),
  CHECK (FeedbackScore BETWEEN 1 AND 10),
  CHECK (IsChurned IN (0,1))
);
```

`CustomerID` uniquely identifies each customer, and the `CHECK` rules reject invalid values.

### 📥 2. Insert Data

```sql
INSERT INTO CustomerSubscriptionsDB
(CustomerID,Name,Age,Gender,SubscriptionType,SubscriptionDate,
 LastLoginDate,TotalSessions,FeedbackScore,IsChurned,AgeGroup)
VALUES
('CUST001','Vihaan Mehta',27,'Male','Yearly','2024-12-23','2026-10-27',19,4,0,'26-35'),
-- ... 99 more records
;
```

---

## 🧠 Analysis Queries

### 1️⃣ Active vs Churned by Subscription Type
```sql
SELECT SubscriptionType,
  SUM(CASE WHEN IsChurned=0 THEN 1 ELSE 0 END) AS ActiveCustomers,
  SUM(CASE WHEN IsChurned=1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
  COUNT(*) AS TotalCustomers
FROM CustomerSubscriptionsDB GROUP BY SubscriptionType;
```

### 2️⃣ Average Feedback by Plan and Gender
```sql
SELECT SubscriptionType, Gender,
  ROUND(AVG(FeedbackScore),2) AS AverageFeedbackScore
FROM CustomerSubscriptionsDB GROUP BY SubscriptionType, Gender
ORDER BY SubscriptionType, Gender;
```

### 3️⃣ Low Sessions and Low Feedback
```sql
SELECT CustomerID, Name, TotalSessions, FeedbackScore, IsChurned
FROM CustomerSubscriptionsDB
WHERE TotalSessions < 5 AND FeedbackScore < 5;
```

### 4️⃣ Inactive for More Than 60 Days
```sql
SELECT CustomerID, Name, LastLoginDate,
  DATEDIFF(CURDATE(), LastLoginDate) AS DaysSinceLastLogin
FROM CustomerSubscriptionsDB
WHERE LastLoginDate < DATE_SUB(CURDATE(), INTERVAL 60 DAY);
```

### 5️⃣ Churn Rate by Subscription Type
```sql
SELECT SubscriptionType, COUNT(*) AS TotalCustomers,
  SUM(IsChurned) AS ChurnedCustomers,
  ROUND(100.0*SUM(IsChurned)/COUNT(*),2) AS ChurnRatePercent
FROM CustomerSubscriptionsDB GROUP BY SubscriptionType;
```

### 6️⃣ Top 10 Longest Subscriptions
```sql
SELECT CustomerID, Name, SubscriptionType, SubscriptionDate,
  DATEDIFF(CURDATE(), SubscriptionDate) AS SubscriptionDays
FROM CustomerSubscriptionsDB
ORDER BY SubscriptionDate ASC LIMIT 10;
```

### 7️⃣ Age-Group-wise Churn
```sql
SELECT AgeGroup, COUNT(*) AS TotalCustomers,
  SUM(IsChurned) AS ChurnedCustomers,
  ROUND(100.0*SUM(IsChurned)/COUNT(*),2) AS ChurnRatePercent
FROM CustomerSubscriptionsDB GROUP BY AgeGroup
ORDER BY FIELD(AgeGroup,'18-25','26-35','36-45','46-55','56+');
```

---

## 🖥️ Sample Output

**Query 1 — Active vs churned**
```
+------------------+-----------------+------------------+----------------+
| SubscriptionType | ActiveCustomers | ChurnedCustomers | TotalCustomers |
+------------------+-----------------+------------------+----------------+
| Yearly           |              16 |                1 |             17 |
| Monthly          |              30 |               21 |             51 |
| Quarterly        |              27 |                5 |             32 |
+------------------+-----------------+------------------+----------------+
```

**Query 5 — Churn rate by plan**
```
+------------------+----------------+------------------+------------------+
| SubscriptionType | TotalCustomers | ChurnedCustomers | ChurnRatePercent |
+------------------+----------------+------------------+------------------+
| Yearly           |             17 |                1 |             5.88 |
| Monthly          |             51 |               21 |            41.18 |
| Quarterly        |             32 |                5 |            15.63 |
+------------------+----------------+------------------+------------------+
```

**Query 7 — Churn rate by age group**
```
+----------+----------------+------------------+------------------+
| AgeGroup | TotalCustomers | ChurnedCustomers | ChurnRatePercent |
+----------+----------------+------------------+------------------+
| 18-25    |              8 |                2 |            25.00 |
| 26-35    |             26 |                9 |            34.62 |
| 36-45    |             14 |                3 |            21.43 |
| 46-55    |             16 |                3 |            18.75 |
| 56+      |             36 |               10 |            27.78 |
+----------+----------------+------------------+------------------+
```

---

## 📊 Excel Dashboard

The workbook has a **Dataset** sheet and a **Dashboard** sheet.

| KPI Card | Value |
|----------|-------|
| Total Customers | 100 |
| Churn Rate | 27.0% |
| Average Feedback | 6.13 |
| Average Days Since Login | 49.8 |

| Chart | Type |
|-------|------|
| Churned vs Active Customers | Pie |
| Churn Rate by Subscription Type | Column |
| Monthly Churn Trend (grouped by subscription month) | Line |
| Feedback Score vs Total Sessions | Scatter |

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| 🐬 **MySQL 8.0+** | Database and SQL analysis |
| 📊 **Microsoft Excel** | Dashboard and charts |
| 📄 **CSV** | Dataset storage |

---

## 📈 Results & Insights

- 📌 **Overall churn:** 27 of 100 customers (27%), with 73 active
- 📅 **Plan type:** Monthly has the highest churn (41.2%), Yearly the lowest (5.9%)
- 👥 **Age group:** 26-35 has the highest churn rate (34.6%)
- 🚨 **At risk:** 11 customers have fewer than 5 sessions and feedback below 5
- ⏳ **Inactive:** 24 customers had not logged in for over 60 days (as of 17 Dec 2026)
- ⭐ **Feedback:** Average score is 6.13 out of 10

---

## 💡 Business Suggestions

- Contact customers with low feedback scores and resolve their service issues.
- Send reminders, class recommendations and wellness content to low-attendance customers.
- Offer renewal benefits to at-risk monthly subscribers.
- Run a win-back campaign for customers inactive for more than 60 days.
- Review churn by plan and age group every month.

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🎓 **Beginner Friendly** | Simple queries that answer clear business questions |
| 🔁 **End to End** | Goes from raw data to SQL, dashboard and recommendations |
| 🧪 **Extensible** | Payments, attendance or plan pricing can be added later |

---

## ⚠️ Known Issues

- `ChurnAnalysis.sql` contains pasted result tables that are not commented out, so running the whole file gives syntax errors.
- Dashboard dropdowns do not filter the KPI cards or charts; the values are static.
- Queries 4 and 6 use `CURDATE()`, so their results change with the run date.

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

---

## 👤 Author

<div align="center">

### Priya Vadsak

[![GitHub](https://img.shields.io/badge/GitHub-23se02ml213--design-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/23se02ml213-design)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/priya-vadsak-4347294300/)

**🎓 Role:** SQL Learner \
**📍 Location:** India \
**🛠️ Skills:** SQL, MySQL, Excel

</div>

---

## 🙏 Acknowledgements

- 📚 [MySQL Official Docs](https://dev.mysql.com/doc/) — Reference manual
- 🔍 [W3Schools SQL](https://www.w3schools.com/sql/) — Beginner SQL reference
- 🧠 [GeeksForGeeks SQL Tutorial](https://www.geeksforgeeks.org/sql-tutorial/) — Query concepts

---

<div align="center">

*Made with ❤️ and ☕ — Last updated: December 2026*

</div>
