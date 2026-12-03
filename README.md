<div align="center">

# 🧭 Data Engineer Job Market Analysis

*Exploring the data job market with SQL: top-paying roles, in-demand skills, and where high demand meets high salary.*

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![VS Code](https://img.shields.io/badge/Editor-VS%20Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white)
![Git](https://img.shields.io/badge/Version%20Control-Git-F05032?style=for-the-badge&logo=git&logoColor=white)

[**📂 Browse the SQL queries →**](/project/)

</div>

---

## 📑 Contents

- [📌 Introduction](#-introduction)
- [🌱 Background](#-background)
- [🧰 Tools I Used](#-tools-i-used)
- [🔍 The Analysis](#-the-analysis)
- [💡 What I Learned](#-what-i-learned)
- [🏁 Conclusions](#-conclusions)

---

## 📌 Introduction

This project explores the data job market, focusing on **data engineer roles** and examining:

- 💰 **Top-paying jobs**
- 🛠️ **In-demand skills**
- 🎯 **Where high demand meets high salary**

---

## 🌱 Background

Motivated by my interest in data-related jobs, I started learning in depth about the skills these roles require, beginning with SQL. This project uses SQL to analyze job postings stored in a database.

I am following a tutorial by [Luke Barousse](https://www.youtube.com/watch?v=7mz73uXD9DA) and using the [Job Posting Data](https://drive.google.com/drive/folders/1moeWYoUtUklJO6NJdWo9OV8zWjRn0rjN). The database contains rich information about job postings, including salaries, locations, and required skills.

---

## 🧰 Tools I Used

To deepen my SQL skills, I use four main tools:

| Tool | Role |
| :--- | :--- |
| 🟦 **SQL** | The core of my analysis, turning the large database into readable result tables. |
| 🐘 **PostgreSQL** | The database management system I chose, well suited to handling job posting data. |
| 💻 **Visual Studio Code** | The editor I use to manage the database, run queries, and do other programming work. |
| 🐙 **Git & GitHub** | Version control and sharing for my SQL scripts and analysis, supporting collaboration and project management. |

---

## 🔍 The Analysis

### 1. Top Paying Data Engineer Jobs

To identify the highest-paying jobs in the market, I filtered data engineer positions by average yearly salary and location, focusing on SEA jobs. This query highlights the high paying opportunities in the field.

```sql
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
    job_country IN ('Indonesia', 'Singapore', 'Malaysia', 'Thailand', 'Philippines', 'Vietnam')
ORDER BY salary_year_avg DESC, job_id
LIMIT 15;
```

Here's the breakdown of the top data engineer jobs in 2023:

- **Data Focused Country:** The top 15 are spread across Vietnam, Malaysia, and Singapore (4 each), with the Philippines (2) and Indonesia (1) behind them.
- **Exciting Compensation:** The roles offer attractive salaries especially in the SEA region, ranging from about 147.5k USD to 165k USD yearly.
- **Employer Diversity:** The 15 jobs come from 11 different companies, with KMS Technology the only one to appear three times, so no single employer dominates. This means that data engineer is widely needed on companies across the SEA region.
- **Job Title Category:** The titles vary, including data architect, engineer, lead/senior, staff, consultant, and analytics roles.

<p align="center">
  <img src="assets/1_top_paying_roles.png" alt="Average salary for the top 15 paying data engineer jobs" width="85%">
  <br>
  <em>Bar graph visualizing the average salary for the top 15 paying data engineer jobs, grouped by job title, built from my SQL query results</em>
</p>

### 2. Skills for Top Paying Jobs

To get a grasp on what skills are required for the top-paying jobs, I joined the job postings with the skills data table, offering clarity into what employers value for high-compensation roles.

```sql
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
        job_country IN ('Indonesia', 'Singapore', 'Malaysia', 'Thailand', 'Philippines', 'Vietnam')
    ORDER BY salary_year_avg DESC, job_id
    LIMIT 15
)

SELECT 
    tsj.*,
    sd.skills
FROM top_salary_jobs as tsj
INNER JOIN skills_job_dim as sjd on tsj.job_id = sjd.job_id
INNER JOIN skills_dim as sd on sjd.skill_id = sd.skill_id
ORDER BY tsj.salary_year_avg DESC;
```

Here's the breakdown of the most demanded skills for the top 15 highest paying data engineer jobs in 2023:

- **SQL** is leading with a count of 9.
- **Python** follows closely with a count of 8.
- **Spark**, **Hadoop**, **Java**, and **Flow** are next, each with a count of 5. Other skills like **AWS**, **Azure**, **Power BI**, **Redshift**, and **Scala** each appear 4 times.

> 💡 These findings imply that the data engineer role has a very high skill ceiling to conquer.

<p align="center">
  <img src="assets/2_top_paying_roles_skills.png" alt="Skill counts for the top 15 paying data engineer jobs" width="85%">
  <br>
  <em>Bar graph visualizing the count of skills for the top 15 paying jobs for data engineer, built from my SQL query results</em>
</p>

### 3. In-Demand Skills for Data Engineering

This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand to improve as a data engineer.

```sql
SELECT
    sd.skills,
    COUNT(j.*) AS skill_count
FROM job_postings_fact as j

INNER JOIN skills_job_dim as sjd ON j.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id

WHERE j.job_title_short = 'Data Engineer'
GROUP BY sd.skills
ORDER BY skill_count DESC LIMIT 15;
```

Here's the breakdown of the most demanded skills for data engineers in 2023:

- **SQL** and **Python** are near-universal requirements.
- Cloud platforms (**AWS, Azure, GCP**) form a clear second tier.
- Big-data processing tools (**Spark, Kafka, Hadoop, Scala**) cluster tightly.
- Modern data-stack tools (**Databricks, Snowflake, Airflow**) are emerging but not yet baseline.
- Supporting skills (**NoSQL, Git**) round out the profile.

<p align="center">
  <img src="assets/3_top_demanded_skills.png" alt="Most demanded skills for data engineers" width="85%">
  <br>
  <em>Bar graph visualizing the count of skills demanded for data engineer roles, built from my SQL query results</em>
</p>

### 4. Skills Based on Salary

Exploring the average salaries associated with different skills revealed which skills are the highest paying.

```sql
SELECT
    sd.skills,
    AVG(j.salary_year_avg) :: INT AS avg_salary 
FROM job_postings_fact as j

INNER JOIN skills_job_dim as sjd ON j.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id

WHERE j.job_title_short = 'Data Engineer' AND j.salary_year_avg IS NOT NULL
GROUP BY sd.skills
ORDER BY avg_salary DESC LIMIT 15;
```

Here's a breakdown of the results for top paying skills for Data Engineer:

- **JavaScript & Web Ecosystem Premium:** Top average salaries are commanded by professionals skilled in JavaScript frameworks and databases (Node, Mongo, Vue), reflecting a high market valuation for full-stack development and modern web application infrastructure.
- **Specialized & Niche Languages:** Proficiency in specialized or emerging languages (Solidity for blockchain, Clojure) and traditional scripting languages (Perl) indicates lucrative opportunities for developers who step outside standard enterprise stacks to fill niche technical demands.
- **DevOps & Infrastructure Proficiency:** Knowledge of version control and deployment tools (CodeCommit, Ubuntu) highlights the growing crossover between software development and operations, with a premium placed on skills that facilitate deployment automation and environment management.

<p align="center">
  <img src="assets/4_top_salary_skills.png" alt="Top 15 skills by average salary" width="85%">
  <br>
  <em>Bar graph visualizing the top 15 skills with the highest salary, built from my SQL query results</em>
</p>

### 5. Most Optimal Skills to Learn

Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill and career development.

```sql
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
```

Here's a breakdown of the most optimal skills for Data Engineer in 2023:

- **Demand leaders:** SQL and Python have the highest skill counts in both lists, but their average salaries ($128,303 to $132,200) are among the lowest in these tables.
- **Big data and streaming premium:** Kafka has the highest average salary in both lists ($141,731 on-site, $150,549 remote), and Spark is above $135,000 in both.
- **Remote vs. on-site:** Remote Python ($132,200) edges out on-site Python ($132,087). Airflow and Redshift make the remote top 10 but not the on-site top 10, while Hadoop and NoSQL appear only in the on-site list.

| Skills | Work From Home | Skill Count | Avg Salary ($) |
| :--- | :---: | ---: | ---: |
| sql | No | 2,621 | 128,303 |
| python | No | 2,506 | 132,087 |
| aws | No | 1,633 | 134,344 |
| spark | No | 1,350 | 135,486 |
| azure | No | 1,205 | 129,063 |
| java | No | 1,015 | 137,201 |
| snowflake | No | 870 | 138,135 |
| hadoop | No | 741 | 135,411 |
| kafka | No | 738 | 141,731 |
| nosql | No | 729 | 136,562 |
| sql | Yes | 568 | 129,191 |
| python | Yes | 535 | 132,200 |
| aws | Yes | 367 | 132,865 |
| azure | Yes | 254 | 129,574 |
| spark | Yes | 237 | 139,838 |
| snowflake | Yes | 202 | 134,373 |
| airflow | Yes | 151 | 138,518 |
| redshift | Yes | 141 | 132,980 |
| java | Yes | 139 | 138,087 |
| kafka | Yes | 134 | 150,549 |

---

## 💡 What I Learned

Working through this project changed how I use SQL. Before, I wrote queries until they ran. Now I check that they return the right rows:

- **Joins and CTEs:** I combined job postings with company and skill tables using LEFT and INNER JOINs, and used a WITH clause to limit the top 15 jobs before joining to skills.
- **Aggregation:** I used GROUP BY with COUNT and AVG to rank skills by demand and by average salary, including grouping by two columns to compare remote and on-site roles.
- **Per-group limits with UNION ALL:** I wrapped each SELECT in parentheses so the remote and on-site lists could each have their own `ORDER BY` and `LIMIT 10`, then combined them into one result.
- **Checking the data:** My first location filter missed most city-level postings. I found this by checking the values in the data and switched to `job_country`, which covered more postings.
- **Repeatable results:** When salaries tied, I added `job_id` to the sort so the top 15 stays the same every time I run the query.

---

## 🏁 Conclusions

### Insights

From the analysis, several insights emerged for data engineer roles in SEA (2023 data):

1. **Top-Paying Jobs:** The 15 highest-paying postings range from about $147.5k to $165k a year, spread across Vietnam, Malaysia, and Singapore, with no single employer dominating.
2. **Skills for Top-Paying Jobs:** SQL and Python appear most often among these high-paying roles, with AWS, Azure, and Spark close behind.
3. **Most In-Demand Skills:** SQL and Python are the most requested skills overall. Cloud platforms (AWS, Azure) and big-data tools (Spark, Kafka) form the next tier.
4. **Skills with Higher Salaries:** Kafka has the highest average salary among the top 10 skills in both on-site ($141,731) and remote ($150,549) postings. Spark and Snowflake also pay well.
5. **Optimal Skills to Learn:** SQL and Python have the most demand but sit at the lower end of the salary range. Kafka and Spark combine strong demand with high pay, making them good next steps after the basics.

### Closing Thoughts

This project improved my SQL skills and gave me a clearer picture of the data engineer job market. The results point to a practical path: build a strong foundation in SQL and Python, then add cloud and streaming tools like AWS, Spark, and Kafka. The averages and counts here come from one year of postings and don't control for seniority or location, so treat the salary differences as a guide rather than a precise measure.
