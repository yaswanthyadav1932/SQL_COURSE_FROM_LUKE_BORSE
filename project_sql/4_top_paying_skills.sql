select 
skills,
round(avg(salary_year_avg), 0) as avg_salary_year
from job_postings_fact
INNER JOIN skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
where job_title_short = 'Data Analyst' AND
      salary_year_avg is not null 
group by skills
order by avg_salary_year desc
limit 25;