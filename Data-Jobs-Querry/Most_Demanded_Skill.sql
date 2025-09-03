SELECT Skills,count(Skills) As Count
 From(
With Top_Ten AS
(
    SELECT job_id As Id,job_title As Title ,company_dim.name As Company,search_location ,round(avg(salary_year_avg)) AS Salary
    FROM job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE  job_title_short = 'Data Analyst' and salary_year_avg is not null
    GROUP BY job_title , job_id,name
    ORDER BY  Salary DESC
)SELECT Top_Ten.Id,Top_Ten.Title,skills,Top_Ten.Salary 
From Top_Ten
INNER JOIN skills_job_dim ON Top_Ten.Id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
ORDER BY Top_Ten.Salary DESC
) 
GROUP BY Skills
ORDER BY count DESC
Limit 5