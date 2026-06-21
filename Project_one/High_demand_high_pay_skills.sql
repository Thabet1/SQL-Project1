
SELECT
    count(skill_job.job_id) as jobs_total,
    skill_name.skills as name_of_skill,
    ROUND (avg (salary_year_avg), 0)
    as average_salary

FROM
    job_postings_fact
INNER JOIN
    skills_job_dim as skill_job
ON 
    job_postings_fact.job_id = skill_job.job_id
INNER JOIN
    skills_dim as skill_name
ON
    skill_job.skill_id = skill_name.skill_id
    WHERE job_title_short = 'Data Analyst'
    AND job_work_from_home = TRUE
    AND salary_year_avg IS NOT NULL
GROUP BY
    name_of_skill
ORDER BY jobs_total DESC,
average_salary DESC
LIMIT 20
