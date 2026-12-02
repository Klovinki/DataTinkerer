/*
Query to find the top paying jobs for me (Data Engineer)
- Identify top 20 highest paying jobs for Data Engineer
- Remove NULL salaries
- Order by salary in descending order
*/

SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    c.name as company_name
FROM job_postings_fact as j
LEFT JOIN company_dim as c on c.company_id = j.company_id
WHERE 
    salary_year_avg IS NOT NULL AND
    job_title_short = 'Data Engineer' AND
    job_location IN ('Indonesia', 'Singapore', 'Malaysia', 'Thailand', 'Philippines', 'Vietnam')
ORDER BY salary_year_avg DESC
LIMIT 15;