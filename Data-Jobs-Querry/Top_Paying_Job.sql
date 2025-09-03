SELECT job_id As Id,job_title As Title ,company_dim.name As Company,search_location ,round(avg(salary_year_avg)) AS Salary
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE  job_title_short = 'Data Analyst' and salary_year_avg is not null
GROUP BY job_title , job_id,name
ORDER BY  Salary DESC
LIMIT 10;
   