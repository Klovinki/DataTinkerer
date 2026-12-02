/*
Top skills based on their salaries
-To improve as a Data engineer
*/

SELECT
    sd.skills,
    AVG(j.salary_year_avg) :: INT AS avg_salary 
FROM job_postings_fact as j

INNER JOIN skills_job_dim as sjd ON j.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id

WHERE j.job_title_short = 'Data Engineer' AND j.salary_year_avg IS NOT NULL
GROUP BY sd.skills
ORDER BY avg_salary DESC LIMIT 15;

/*
Insight 1: Node and Mongo are associated with the highest salaries
Node ($181,862) and Mongo ($179,403) occupy the top two positions.

This is interesting because they represent technologies from different parts of the development ecosystem:
- Node: JavaScript runtime used for server-side development.
- Mongo: NoSQL database technology.
Their high average salaries may reflect demand for engineers who can develop applications and manage database infrastructure.
Insight 2: Specialized technologies appear among the highest-paying skills
Skills such as Solidity, Rust, and Clojure appear in the ranking.

These are relatively specialized programming technologies:
- Solidity is associated with blockchain and smart contract development.
- Rust is used in systems programming and performance-oriented applications.
- Clojure is a functional programming language.
Their presence suggests that specialized technical expertise can be associated with higher-paying job opportunities.

However, this does not necessarily mean these skills are essential for conventional Data Engineer positions.
Insight 3: Database technologies have strong salary representation
Mongo and Cassandra both appear in the top 15.

This suggests that expertise in NoSQL and distributed database technologies may be valuable in some higher-paying roles.
Insight 4: The highest-paying skills are not exclusively Data Engineering tools
Interestingly, the list includes Vue, Angular, Next.js, and Drupal, which are primarily associated with web development.

This suggests that the dataset may include positions with overlapping responsibilities, or that some Data Engineer job postings request broader software development skills.

[
  {
    "skills": "node",
    "avg_salary": 181862
  },
  {
    "skills": "mongo",
    "avg_salary": 179403
  },
  {
    "skills": "ggplot2",
    "avg_salary": 176250
  },
  {
    "skills": "solidity",
    "avg_salary": 166250
  },
  {
    "skills": "vue",
    "avg_salary": 159375
  },
  {
    "skills": "codecommit",
    "avg_salary": 155000
  },
  {
    "skills": "ubuntu",
    "avg_salary": 154455
  },
  {
    "skills": "clojure",
    "avg_salary": 153663
  },
  {
    "skills": "cassandra",
    "avg_salary": 150255
  },
  {
    "skills": "rust",
    "avg_salary": 147771
  },
  {
    "skills": "drupal",
    "avg_salary": 147500
  },
  {
    "skills": "perl",
    "avg_salary": 145540
  },
  {
    "skills": "next.js",
    "avg_salary": 145000
  },
  {
    "skills": "angular",
    "avg_salary": 143319
  },
  {
    "skills": "scala",
    "avg_salary": 143161
  }
]
*/