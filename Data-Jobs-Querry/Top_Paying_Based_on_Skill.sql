SELECT skills,round(avg(salary_year_avg)) As Salary 
FROM job_postings_fact
INNER JOIN skills_job_dim on skills_job_dim.job_id=job_postings_fact.job_id
INNER JOIN skills_dim on skills_dim.skill_id=skills_job_dim.skill_id 
Where  job_title_short = 'Data Analyst' and salary_year_avg is not NULL
GROUP BY skills
ORDER BY Salary DESC
