SELECT
    job_title,
    job_title_short,
    salary_year_avg,
    job_postings_fact.company_id,
    job_posted_date::date,
    name as company_name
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