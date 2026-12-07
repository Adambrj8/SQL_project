SELECT 
sk.skills,
COUNT(*) AS skill_demand
FROM 
skills_dim as sk
INNER JOIN skills_job_dim as sj
ON sk.skill_id = sj.skill_id
INNER JOIN job_postings_fact as jb
ON jb.job_id = sj.job_id
WHERE 
jb.job_title_short = 'Data Analyst'
GROUP BY 
sk.skills
ORDER BY 
skill_demand DESC
