/*
Query to find the most optimal skills to learn as a Data Engineer
- Focus on skills that are in high demand and have a good salary potential.
- Compare the result for remote vs on-site job opportunities.
*/

With high_demand AS (
    SELECT
        sd.skill_id,
        sd.skills,
        j.job_work_from_home,
        COUNT(j.*) AS skill_count,
        AVG(j.salary_year_avg) :: INT AS avg_salary 
    FROM job_postings_fact as j
    INNER JOIN skills_job_dim as sjd ON j.job_id = sjd.job_id
    INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id
    WHERE j.job_title_short = 'Data Engineer' AND j.salary_year_avg IS NOT NULL
    GROUP BY sd.skill_id, j.job_work_from_home
)

(
    SELECT
        skill_id,
        skills,
        job_work_from_home,
        skill_count,
        avg_salary
    FROM high_demand
    WHERE job_work_from_home = FALSE
    ORDER BY skill_count DESC, avg_salary DESC, skills
    LIMIT 10
)

UNION ALL

(
    SELECT
        skill_id,
        skills,
        job_work_from_home,
        skill_count,
        avg_salary
    FROM high_demand
    WHERE job_work_from_home = TRUE
    ORDER BY skill_count DESC, avg_salary DESC, skills
    LIMIT 10
);

/*
(result to be pasted)
*/
