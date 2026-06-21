WITH top_paying AS
(
SELECT
job_id
FROM 
    job_postings_fact
LEFT JOIN 
    company_dim as company_table
ON 
    job_postings_fact.company_id = company_table.company_id
WHERE 
    job_location = 'Anywhere' 
AND 
    job_title_short = 'Data Analyst'
AND 
    salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
LIMIT 10
)
SELECT
top_paying.*,
count (top_paying.job_id) as skill_req
from
    top_paying

INNER JOIN
    skills_job_dim as skill_job
ON
    top_paying.job_id = skill_job.job_id
INNER JOIN
     skills_dim as skill_name
ON 
    skill_job.skill_id = skill_name.skill_id
    GROUP BY top_paying.job_id