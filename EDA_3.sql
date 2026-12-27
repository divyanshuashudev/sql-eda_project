
-- Question 3: What are the most optimal skills for data engineers—balancing both demand
-- and salary?
--   - Create a ranking column that combines demand count and median salary to identify
--     the most valuable skills.
--   - Focus only on remote Data Engineer positions with specified annual salaries.
--   - Why?
--     - This approach highlights skills that balance market demand and financial reward.
--       It weights core skills appropriately, rather than letting rare, outlier skills distort the
--       results.
SELECT
skills,
MEDIAN(salary_year_avg) AS median_salary,
COUNT(skills) as job_demand,
(median_salary * job_demand) as demand_vs_salary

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
ORDER BY demand_vs_salary DESC
limit 10;
/*
───────────┬───────────────┬────────────┬──────────────────┐
│  skills   │ median_salary │ job_demand │ demand_vs_salary │
│  varchar  │    double     │   int64    │      double      │
├───────────┼───────────────┼────────────┼──────────────────┤
│ python    │      135000.0 │       1133 │      152955000.0 │
│ sql       │      130000.0 │       1128 │      146640000.0 │
│ aws       │   137320.3125 │        783 │   107521804.6875 │
│ spark     │      140000.0 │        503 │       70420000.0 │
│ azure     │      128000.0 │        475 │       60800000.0 │
│ snowflake │      135500.0 │        438 │       59349000.0 │
│ airflow   │      150000.0 │        386 │       57900000.0 │
│ kafka     │      145000.0 │        292 │       42340000.0 │
│ java      │      135000.0 │        303 │       40905000.0 │
│ redshift  │      130000.0 │        274 │       35620000.0 │
└───────────┴───────────────┴────────────┴──────────────────┘
  10 rows                                         4 columns
  */