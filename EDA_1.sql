 -- Question 1: What are the most in-demand skills for data engineers?
--   - Identify the top 10 in-demand skills for data engineers
--   - Focus on remote job postings
--   - Why?
--     - Retrieves the top 10 skills with the highest demand in the remote
--       job market, providing insights into the most valuable skills for data
--       engineers seeking remote work

SELECT
skills,
COUNT(skills) as jo

FROM 
job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
ON sjd.skill_id = sd.skill_id 
WHERE job_title_short = 'Data Engineer'
AND job_work_from_home = true
GROUP BY skills
ORDER BY jo DESC
limit 10;
/*
┌────────────┬───────┐
│   skills   │  jo   │
│  varchar   │ int64 │
├────────────┼───────┤
│ sql        │  7508 │
│ python     │  7249 │
│ aws        │  4182 │
│ azure      │  3535 │
│ spark      │  3393 │
│ airflow    │  2539 │
│ snowflake  │  2198 │
│ java       │  1852 │
│ databricks │  1733 │
│ scala      │  1647 │
└────────────┴───────┘
  10 rows  2 columns
*/