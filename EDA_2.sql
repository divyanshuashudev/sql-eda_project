-- Question 2: What are the highest-paying skills for data engineers?
--   - Calculate the median salary for each skill required in data engineer
--     positions
--   - Focus on remote positions with specified salaries
--   - Include skill frequency to identify both salary and demand
--   - Why?
--     - Helps identify which skills command the highest compensation
--       while also showing how common those skills are, providing a more
--       complete picture for skill development priorities.
--     - The median is used instead of the average to reduce the impact of
--       outlier salaries.
SELECT
            skills,
            MEDIAN(salary_year_avg) AS median_salary,
            COUNT(skills) as demand_count
            
            FROM 
            job_postings_fact AS jpf
            INNER JOIN skills_job_dim AS sjd
            ON jpf.job_id = sjd.job_id
            INNER JOIN skills_dim AS sd 
            ON sjd.skill_id = sd.skill_id 
            WHERE job_title_short = 'Data Engineer'
            AND job_work_from_home = true
            AND salary_year_avg IS NOT NULL
            GROUP BY skills
            HAVING COUNT(skills)>25
            ORDER BY median_salary DESC
            limit 10;
/* ┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ golang     │      184000.0 │           39 │
│ terraform  │      184000.0 │          193 │
│ spring     │      175500.0 │           33 │
│ graphql    │      167500.0 │           28 │
│ typescript │      151000.0 │           39 │
│ kubernetes │      150500.0 │          147 │
│ ruby       │      150000.0 │           48 │
│ airflow    │      150000.0 │          386 │
│ kafka      │      145000.0 │          292 │
│ pyspark    │      140000.0 │          152 │
└────────────┴───────────────┴──────────────┘
  10 rows                         3 columns
