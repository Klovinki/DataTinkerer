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

/*
[
  {
    "skills": "sql",
    "skill_count": "113375"
  },
  {
    "skills": "python",
    "skill_count": "108265"
  },
  {
    "skills": "aws",
    "skill_count": "62174"
  },
  {
    "skills": "azure",
    "skill_count": "60823"
  },
  {
    "skills": "spark",
    "skill_count": "53789"
  },
  {
    "skills": "java",
    "skill_count": "35642"
  },
  {
    "skills": "kafka",
    "skill_count": "29163"
  },
  {
    "skills": "hadoop",
    "skill_count": "28883"
  },
  {
    "skills": "scala",
    "skill_count": "28791"
  },
  {
    "skills": "databricks",
    "skill_count": "27532"
  },
  {
    "skills": "snowflake",
    "skill_count": "26681"
  },
  {
    "skills": "airflow",
    "skill_count": "25556"
  },
  {
    "skills": "gcp",
    "skill_count": "22251"
  },
  {
    "skills": "nosql",
    "skill_count": "22017"
  },
  {
    "skills": "git",
    "skill_count": "19300"
  }
]
*/