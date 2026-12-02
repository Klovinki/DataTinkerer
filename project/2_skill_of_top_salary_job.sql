/*
    Query to find the top paying skills required for me (Data Engineer)
    - Use the top salary job postings from the previous query to identify the top skills required for top salary job as a Data Engineer
    - To better understand the skills that is highly demanded as a Data Engineer.
*/

WITH top_salary_jobs AS (
    SELECT
        job_id,
        job_title,
        salary_year_avg,
        c.name as company_name
    FROM job_postings_fact as j
    LEFT JOIN company_dim as c on c.company_id = j.company_id
    WHERE 
        salary_year_avg IS NOT NULL AND
        job_title_short = 'Data Engineer' AND
        job_location IN ('Indonesia', 'Singapore', 'Malaysia', 'Thailand', 'Philippines', 'Vietnam')
    ORDER BY salary_year_avg DESC
    LIMIT 15
)

SELECT 
    tsj.*,
    sd.skills
FROM top_salary_jobs as tsj
INNER JOIN skills_job_dim as sjd on tsj.job_id = sjd.job_id
INNER JOIN skills_dim as sd on sjd.skill_id = sd.skill_id
ORDER BY tsj.salary_year_avg DESC;

/*

Key insights
1. SQL is almost a universal requirement.

SQL appears in 13 out of 15 postings. This suggests that querying and manipulating relational data is a core expectation for Data Engineer roles.

2. Python is nearly as important as SQL.

Python appears in 11 postings. Its high frequency alongside SQL suggests that employers expect candidates to combine database querying with programming and data processing capabilities.

3. Big Data technologies are highly relevant.

Spark and Hadoop appear in 8 and 7 postings, respectively. Together, they indicate demand for technologies used in distributed data processing and large-scale data infrastructure.

4. Cloud platforms are important, too.

AWS appears in 6 postings, while Azure appears in 4. This suggests that cloud infrastructure knowledge is a meaningful part of the skill requirements.

5. The skill requirements are broader than programming.

Airflow, Tableau, and other tools indicate that some employers also value workflow orchestration, analytics, and data visualization.
*/


/*
[
  {
    "job_id": 1022696,
    "job_title": "BD/XAB Data Architect",
    "salary_year_avg": "165000.0",
    "company_name": "Bosch Group",
    "skills": "java"
  },
  {
    "job_id": 1022696,
    "job_title": "BD/XAB Data Architect",
    "salary_year_avg": "165000.0",
    "company_name": "Bosch Group",
    "skills": "hadoop"
  },
  {
    "job_id": 1022696,
    "job_title": "BD/XAB Data Architect",
    "salary_year_avg": "165000.0",
    "company_name": "Bosch Group",
    "skills": "sap"
  },
  {
    "job_id": 1022696,
    "job_title": "BD/XAB Data Architect",
    "salary_year_avg": "165000.0",
    "company_name": "Bosch Group",
    "skills": "flow"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "sql"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "python"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "go"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "aws"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "redshift"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "snowflake"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "airflow"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "tableau"
  },
  {
    "job_id": 855635,
    "job_title": "Data Engineering Lead",
    "salary_year_avg": "147500.0",
    "company_name": "ExpressVPN",
    "skills": "terraform"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "sql"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "azure"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "snowflake"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "spark"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "hadoop"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "tableau"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "power bi"
  },
  {
    "job_id": 91991,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "flow"
  },
  {
    "job_id": 858848,
    "job_title": "Staff Engineer, Data Analytics Engineering",
    "salary_year_avg": "147500.0",
    "company_name": "Western Digital",
    "skills": "sql"
  },
  {
    "job_id": 858848,
    "job_title": "Staff Engineer, Data Analytics Engineering",
    "salary_year_avg": "147500.0",
    "company_name": "Western Digital",
    "skills": "python"
  },
  {
    "job_id": 858848,
    "job_title": "Staff Engineer, Data Analytics Engineering",
    "salary_year_avg": "147500.0",
    "company_name": "Western Digital",
    "skills": "mysql"
  },
  {
    "job_id": 858848,
    "job_title": "Staff Engineer, Data Analytics Engineering",
    "salary_year_avg": "147500.0",
    "company_name": "Western Digital",
    "skills": "tableau"
  },
  {
    "job_id": 858848,
    "job_title": "Staff Engineer, Data Analytics Engineering",
    "salary_year_avg": "147500.0",
    "company_name": "Western Digital",
    "skills": "alteryx"
  },
  {
    "job_id": 858848,
    "job_title": "Staff Engineer, Data Analytics Engineering",
    "salary_year_avg": "147500.0",
    "company_name": "Western Digital",
    "skills": "flow"
  },
  {
    "job_id": 781558,
    "job_title": "Senior/Staff Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Bosch Group",
    "skills": "spark"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "sql"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "python"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "shell"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "dynamodb"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "aws"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "redshift"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "spark"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "pandas"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "numpy"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "hadoop"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "kafka"
  },
  {
    "job_id": 284605,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Biofourmis",
    "skills": "unix"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "sql"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "python"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "scala"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "java"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "shell"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "spark"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "hadoop"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "linux"
  },
  {
    "job_id": 423928,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Lynx Analytics",
    "skills": "sap"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "sql"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "python"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "nosql"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "azure"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "aws"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "spark"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "hadoop"
  },
  {
    "job_id": 154770,
    "job_title": "Data Engineer",
    "salary_year_avg": "147500.0",
    "company_name": "Unison Consulting Pte Ltd",
    "skills": "flow"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "sql"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "python"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "java"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "spark"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "pyspark"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "airflow"
  },
  {
    "job_id": 405539,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "146500.0",
    "company_name": "Bosch Group",
    "skills": "hadoop"
  },
  {
    "job_id": 686290,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "134241.0",
    "company_name": "Bosch Group",
    "skills": "sql"
  },
  {
    "job_id": 686290,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "134241.0",
    "company_name": "Bosch Group",
    "skills": "python"
  },
  {
    "job_id": 686290,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "134241.0",
    "company_name": "Bosch Group",
    "skills": "spark"
  },
  {
    "job_id": 686290,
    "job_title": "IT Data Engineer",
    "salary_year_avg": "134241.0",
    "company_name": "Bosch Group",
    "skills": "hadoop"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "sql"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "python"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "r"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "azure"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "aws"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "gcp"
  },
  {
    "job_id": 1100937,
    "job_title": "Data Engineer",
    "salary_year_avg": "98301.5",
    "company_name": "Publicis Groupe",
    "skills": "spark"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "sql"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "python"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "azure"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "aws"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "gcp"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "tensorflow"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "pytorch"
  },
  {
    "job_id": 277032,
    "job_title": "Data Engineer (MIDI and Audio)",
    "salary_year_avg": "96773.0",
    "company_name": "BandLab Technologies",
    "skills": "scikit-learn"
  },
  {
    "job_id": 315580,
    "job_title": "Data Engineer",
    "salary_year_avg": "96773.0",
    "company_name": "Infosys Singapore & Australia",
    "skills": "sql"
  },
  {
    "job_id": 315580,
    "job_title": "Data Engineer",
    "salary_year_avg": "96773.0",
    "company_name": "Infosys Singapore & Australia",
    "skills": "python"
  },
  {
    "job_id": 315580,
    "job_title": "Data Engineer",
    "salary_year_avg": "96773.0",
    "company_name": "Infosys Singapore & Australia",
    "skills": "aws"
  },
  {
    "job_id": 315580,
    "job_title": "Data Engineer",
    "salary_year_avg": "96773.0",
    "company_name": "Infosys Singapore & Australia",
    "skills": "airflow"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "sql"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "python"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "nosql"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "mongodb"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "mongodb"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "airflow"
  },
  {
    "job_id": 1235967,
    "job_title": "Data Engineer - Hanoi - MX109",
    "salary_year_avg": "96773.0",
    "company_name": "MindX Jobs",
    "skills": "flow"
  },
  {
    "job_id": 401405,
    "job_title": "Data Engineer - CT-FNC230706 004/02",
    "salary_year_avg": "96773.0",
    "company_name": "Xcellink Pte Ltd",
    "skills": "sql"
  }
]
*/