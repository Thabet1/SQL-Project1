
SELECT
    ROUND (avg (salary_year_avg), 0) as average_salary,
    skill_job.skill_id,
     skill_info.skills as skill_name

FROM job_postings_fact

INNER JOIN skills_job_dim as skill_job
ON job_postings_fact.job_id = skill_job.job_id

INNER JOIN skills_dim as skill_info
ON skill_job.skill_id = skill_info.skill_id

WHERE salary_year_avg IS NOT NULL 
AND job_title_short = 'Data Analyst'

GROUP BY skill_job.skill_id, skill_name
ORDER BY average_salary DESC
