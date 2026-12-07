WITH top_paying_jobs AS(
    SELECT
 job_postings_fact.job_id,
salary_year_avg,
name as company_name
FROM
 job_postings_fact
LEFT JOIN
 company_dim 
 ON
 job_postings_fact.company_id = company_dim.company_id
WHERE 
job_title_short = 'Data Analyst' 
AND salary_year_avg IS NOT NULL 
AND job_location = 'Anywhere'
ORDER BY
 salary_year_avg DESC
LIMIT 10
)
SELECT 
tp.*,
skills as required_skill
FROM skills_dim as sk
INNER JOIN skills_job_dim as sj 
ON sk.skill_id = sj.skill_id
INNER JOIN top_paying_jobs as tp on tp.job_id = sj.job_id
