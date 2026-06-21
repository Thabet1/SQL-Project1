WITH job_skill_linked AS
(

SELECT
    count(skill_job.job_id) as jobs_total,
    skill_job.skill_id,
    skill_name.skills as name_of_skill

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
GROUP BY
    skill_job.skill_id,
    name_of_skill
)
SELECT
    job_skill_linked.*
FROM
job_skill_linked
ORDER BY jobs_total DESC
LIMIT 5
