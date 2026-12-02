/*
    Query to find the top demand skills required for me (Data Engineer)
    - Use the job postings data to identify the most in-demand skills for Data Engineer roles.
    - This will help me understand which skills are most sought after in the job market.
*/

SELECT
    sd.skills,
    COUNT(j.*) AS skill_count
FROM job_postings_fact as j

INNER JOIN skills_job_dim as sjd ON j.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id

WHERE j.job_title_short = 'Data Engineer'
GROUP BY sd.skills
ORDER BY skill_count DESC LIMIT 15;