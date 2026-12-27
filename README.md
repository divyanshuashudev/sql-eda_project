
# 🔍 Exploratory Data Analysis w/ SQL: Remote Data Engineer Job Market

```mermaid
flowchart LR
    subgraph Cloud["☁️ MotherDuck Cloud (data_jobs)"]
        F[(job_postings_fact)]
        B[(skills_job_dim<br/>Bridge Table)]
        D1[(skills_dim)]
        D2[(company_dim)]
    end

    subgraph Dev["💻 Local Dev (Zorin OS / ORION)"]
        VSC[VS Code]
        CLI["DuckDB CLI v2.0.1<br/>md:data_jobs"]
        Q1["EDA_1.sql<br/>Demand"]
        Q2["EDA_2.sql<br/>Median Salary"]
        Q3["EDA_3.sql<br/>Optimal Score"]
    end

    subgraph Out["📦 Deliverable"]
        GH["GitHub Repo<br/>SQL + Insights"]
    end

    Cloud <-->|motherduck_token| CLI
    VSC --> CLI
    Q1 & Q2 & Q3 --> CLI
    CLI --> GH

```

A SQL project analyzing the remote **Data Engineer** job market using real-world job posting data from `data_jobs` in **MotherDuck**, queried locally with **DuckDB CLI v2.0.1** in VS Code on Zorin OS. It demonstrates my ability to **write clean analytical SQL, navigate star-schema data models safely, and turn business questions into data-driven insights**.

---

## 🧾 Executive Summary (For Hiring Managers)

* ✅ **Project scope:** Built **3 analytical queries** answering key questions about the remote data engineer job market
* ✅ **Data modeling:** Used **multi-table `INNER JOIN`s** across fact, bridge, and dimension tables while protecting posting-level grain
* ✅ **Analytics:** Applied **`MEDIAN()`**, **`COUNT()`**, **`NULL` filtering**, and composite scoring to evaluate skill demand, pay, and overall value
* ✅ **Outcomes:** Identified core in-demand skills, outlier-resistant salary benchmarks, and high-ROI skills to prioritize

If you only have a minute, review these:

1. [`EDA_1.sql`](https://www.google.com/search?q=./EDA_PROJECTS/EDA_1.sql) – top 10 in-demand remote skills with multi-table joins
2. [`EDA_2.sql`](https://www.google.com/search?q=./EDA_PROJECTS/EDA_2.sql) – highest-paying remote skills using `MEDIAN()` and aligned skill frequency
3. [`EDA_3.sql`](https://www.google.com/search?q=./EDA_PROJECTS/EDA_3.sql) – optimal skills combining demand count and median salary

---

## 🧩 Problem & Context

Job market analysts and aspiring data engineers need to answer three practical questions:

* 🎯 **Most in-demand:** *Which skills are most requested for remote data engineers?*
* 💰 **Highest paid:** *Which skills command the highest median salaries (with disclosed pay)?*
* ⚖️ **Best trade-off:** *Which skills balance market demand and financial reward?*

This project queries a **data warehouse** structured as a star schema with a bridge table:

```mermaid
erDiagram
    job_postings_fact {
        int job_id PK
        int company_id FK
        string job_title_short
        string job_title
        bool job_work_from_home
        double salary_year_avg
    }
    skills_job_dim {
        int job_id PK,FK
        int skill_id PK,FK
    }
    skills_dim {
        int skill_id PK
        string skills
        string type
    }
    company_dim {
        int company_id PK
        string name
    }

    company_dim ||--o{ job_postings_fact : posts
    job_postings_fact ||--o{ skills_job_dim : requires
    skills_dim ||--o{ skills_job_dim : maps_to

```

* **Fact Table (`job_postings_fact`):** Central table containing job posting events (titles, remote flag, annual salaries, dates, and `company_id` FK)
* **Dimension Tables:**
* `company_dim` – Company details linked to job postings
* `skills_dim` – Catalog of skill names and categories


* **Bridge Table (`skills_job_dim`):** Resolves the many-to-many relationship between job postings and skills without duplicating posting rows or inflating salary aggregates

---

## 🧰 Tech Stack

* 🐤 **Query Engine:** DuckDB CLI v2.0.1 for fast OLAP-style analytical queries
* ☁️ **Cloud Database:** MotherDuck (`data_jobs` workspace connected via `motherduck_token`)
* 🧮 **Language:** SQL (ANSI-style with DuckDB analytical functions)
* 📊 **Data Model:** Star schema with fact + dimension + bridge tables
* 🛠️ **Development:** VS Code + Terminal on Zorin OS (Linux)
* 📦 **Version Control:** Git / GitHub for versioned SQL scripts

---

## 📂 Repository Structure

```text
SQL_DATA_ENG_PROJECTS/
├── EDA_PROJECTS/
│   ├── EDA_1.sql    # Demand analysis query
│   ├── EDA_2.sql    # Median salary + frequency query
│   └── EDA_3.sql    # Combined demand × salary optimization query
└── README.md        # You are here

```

---

## 🏗️ Analysis Overview

### Query Structure

1. **[Top Demanded Skills](https://www.google.com/search?q=./EDA_PROJECTS/EDA_1.sql)** – Identifies the top 10 most in-demand skills for remote Data Engineer postings
2. **[Top Paying Skills](https://www.google.com/search?q=./EDA_PROJECTS/EDA_2.sql)** – Calculates the median annual salary (`MEDIAN(salary_year_avg)`) and skill frequency for remote Data Engineer roles with specified salaries
3. **[Optimal Skills](https://www.google.com/search?q=./EDA_PROJECTS/EDA_3.sql)** – Ranks remote Data Engineer skills by multiplying `demand_count * MEDIAN(salary_year_avg)` to balance market volume and compensation

### Key Insights

* 🧠 **Core fundamentals:** *(Replace with your top 2–3 skills & exact counts from `EDA_1.sql`)*
* 💰 **Salary vs. sample size:** Pairing `MEDIAN()` with `skill_frequency` separates genuine high-paying skills from rare, low-count outliers *(add 1–2 examples from `EDA_2.sql`)*
* ⚖️ **Optimal trade-off:** Multiplying demand by median salary highlights core, high-volume skills over niche postings *(add top 2–3 results from `EDA_3.sql`)*

---

## 💻 SQL Skills Demonstrated

### Query Design & Optimization

* **Complex Joins:** Multi-table `INNER JOIN` operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim`
* **Aggregations:** `COUNT()`, `MEDIAN()` (for outlier-resistant salary analysis), and grouping at the skill grain
* **Filtering:** Boolean logic with `WHERE` clauses (`job_title_short`, `job_work_from_home = TRUE`, `salary_year_avg IS NOT NULL`)
* **Sorting & Limiting:** `ORDER BY ... DESC` and `LIMIT` for top-N analysis

### Data Analysis Techniques

* **Grouping:** `GROUP BY` for categorical aggregation by skill
* **Derived Metrics:** Composite scoring (`demand_count * median_salary`) to rank skills balancing volume and compensation
* **NULL Handling:** Filtering `salary_year_avg IS NOT NULL` so frequency counts align strictly with the salary-backed sample
* **Grain Safety:** Navigating bridge-table joins (`skills_job_dim`) without accidentally double-counting job postings

---

## ⚙️ Setup & Run Locally

```bash
# 1. Persist MotherDuck token in ~/.bashrc (never commit your token)
echo 'export motherduck_token="YOUR_TOKEN_HERE"' >> ~/.bashrc
source ~/.bashrc

# 2. Connect directly to data_jobs in MotherDuck
duckdb "md:data_jobs"

```

```sql
SHOW TABLES;
.read EDA_PROJECTS/EDA_1.sql
.read EDA_PROJECTS/EDA_2.sql
.read EDA_PROJECTS/EDA_3.sql

```

```

### Quick Edits Before Pushing
* Paste your real query numbers into the **Key Insights** section after running `EDA_1.sql`, `EDA_2.sql`, and `EDA_3.sql` so every claim matches your actual output.
* If you later add screenshots/charts, drop them in a `readme/` or `images/` folder and link them right under the relevant section.

```