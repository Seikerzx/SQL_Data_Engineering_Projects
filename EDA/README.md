# 🔍 Exploratory Data Analysis w/ SQL: Job Market Analytics

![Project 1 Overview](./Images/1_1_Project1_EDA.png)

A SQL project analyzing the data engineer job market using real job posting data. The queries use joins, filters, and aggregations to compare skill demand and salary.

## 🧾 Executive Summary (For Hiring Managers)

- ✅ **Project scope:** Three analytical queries about the data engineer job market.
- ✅ **Data modeling:** Joins across job postings, skills, and the table that connects them.
- ✅ **Analytics:** Skill rankings by demand, median salary, and a combined score.
- ✅ **Outcomes:** A comparison of commonly requested skills and the salaries associated with them.

If you only have a minute, review these queries:

1. [`01_top_demanded_skills.sql`](./01_top_demanded_skills.sql) — Demand for skills in remote Data Engineer postings.
2. [`02_Most_paid_skills.SQL`](./02_Most_paid_skills.SQL) — Salary analysis by skill.
3. [`03_Optimal_skills.sql`](./03_Optimal_skills.sql) — A score that combines demand and salary.

## 🧩 Problem & Context

- 🎯 **Most in demand:** Which skills are most requested for remote Data Engineer roles?
- 💰 **Highest paid:** Which skills are associated with the highest median salaries?
- ⚖️ **Best trade-off:** Which skills rank well on both demand and salary?

![Data Warehouse Schema](./Images/1_2_Data_Warehouse.png)

- **Fact table — `job_postings_fact`:** One row per job posting, with details such as title, location, and salary.
- **Dimension tables:**
  - `company_dim` describes companies.
  - `skills_dim` describes skills.
- **Bridge table — `skills_job_dim`:** Connects job postings with skills. A posting can request several skills, and a skill can appear in many postings.

## 🧰 Tech Stack

- 🐤 **Query engine:** DuckDB.
- 🧮 **Language:** SQL.
- 📊 **Data model:** Fact, dimension, and bridge tables.
- 🛠️ **Development:** VS Code and the DuckDB CLI.
- 📦 **Version control:** Git and GitHub.

## 📂 Repository Structure

```text
EDA/
├── 01_top_demanded_skills.sql
├── 02_Most_paid_skills.SQL
├── 03_Optimal_skills.sql
├── Images/
│   ├── 1_1_Project1_EDA.png
│   └── 1_2_Data_Warehouse.png
└── README.md
```

## 🏗 Analysis Overview

### Query Structure

1. **Top Demanded Skills:** Ranks the ten most requested skills for remote Data Engineer positions.
2. **Top Paying Skills:** Compares median salaries by skill.
3. **Optimal Skills:** Combines the natural logarithm of demand with median salary in a single score.

### Key Insights

- 🧠 SQL and Python appear among the most requested skills.
- ☁️ AWS and Azure stand out among cloud platforms.
- 🧱 Kubernetes, Docker, and Terraform appear in the salary analysis.
- 🔥 Apache Spark combines strong demand with competitive pay.

## 💻 SQL Skills Demonstrated

### Query Design & Optimization

- **Joins:** `INNER JOIN` connects postings to the skills catalog through the bridge table.
- **Aggregation:** `COUNT()`, `MEDIAN()`, and `ROUND()` summarize demand and salaries.
- **Filtering:** `WHERE` narrows the job postings by role, remote status, or salary availability.
- **Ranking:** `ORDER BY ... DESC` and `LIMIT` select the highest-ranked results.

### Data Analysis Techniques

- **Grouping:** `GROUP BY` produces one result per skill or skill ID, depending on the query.
- **Calculated metrics:** `LN()` transforms demand before it is combined with median salary.
- **Group filtering:** `HAVING` applies a minimum count after grouping.
- **Missing values:** `IS NOT NULL` limits salary analysis to postings with a reported salary.
