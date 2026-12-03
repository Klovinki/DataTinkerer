/*
Query to find the top paying jobs for me (Data Engineer)
- Identify top 15 highest paying jobs for Data Engineer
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
    job_country IN ('Indonesia', 'Singapore', 'Malaysia', 'Thailand', 'Philippines', 'Vietnam')
ORDER BY salary_year_avg DESC, job_id
LIMIT 15;

/*
[
    {
        "job_id": 316935,
        "job_title": "Data Engineering Lead/Data Architect",
        "job_location": "Ho Chi Minh City, Vietnam",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "165000.0",
        "job_posted_date": "2023-04-12 20:28:19",
        "company_name": "KMS Technology"
    },
    {
        "job_id": 403675,
        "job_title": "Data Engineer Lead/Data Architect, KMS Healthcare",
        "job_location": "Da Nang, Hải Châu District, Da Nang, Vietnam",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "165000.0",
        "job_posted_date": "2023-04-27 23:12:05",
        "company_name": "KMS Technology"
    },
    {
        "job_id": 1022696,
        "job_title": "BD/XAB Data Architect",
        "job_location": "Vietnam",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "165000.0",
        "job_posted_date": "2023-04-12 08:28:14",
        "company_name": "Bosch Group"
    },
    {
        "job_id": 717580,
        "job_title": "Senior Consultant - Marketing and Commerce - Data Engineer - MY",
        "job_location": "Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "154000.0",
        "job_posted_date": "2023-12-19 22:17:01",
        "company_name": "Deloitte"
    },
    {
        "job_id": 8731,
        "job_title": "Data Engineer",
        "job_location": "Ho Chi Minh City, Vietnam",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-07-08 12:19:25",
        "company_name": "KMS Technology"
    },
    {
        "job_id": 91991,
        "job_title": "Data Engineer",
        "job_location": "Singapore",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-09-08 16:58:54",
        "company_name": "Unison Consulting Pte Ltd"
    },
    {
        "job_id": 154770,
        "job_title": "Data Engineer",
        "job_location": "Singapore",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-08-07 15:25:09",
        "company_name": "Unison Consulting Pte Ltd"
    },
    {
        "job_id": 192334,
        "job_title": "Data Engineer (Analytics)",
        "job_location": "Makati, Metro Manila, Philippines",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-01-17 00:54:42",
        "company_name": "Avaloq"
    },
    {
        "job_id": 237415,
        "job_title": "Data Engineer",
        "job_location": "Jakarta, Indonesia",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-05-26 10:19:32",
        "company_name": "Beautyhaul"
    },
    {
        "job_id": 284605,
        "job_title": "Data Engineer",
        "job_location": "Singapore",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-03-06 08:56:57",
        "company_name": "Biofourmis"
    },
    {
        "job_id": 311374,
        "job_title": "Senior Consultant - Data Engineer",
        "job_location": "Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-01-10 09:38:30",
        "company_name": "Capco"
    },
    {
        "job_id": 364417,
        "job_title": "Data Engineer",
        "job_location": "Taguig, Metro Manila, Philippines",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-06-05 09:16:18",
        "company_name": "PayMongo"
    },
    {
        "job_id": 423928,
        "job_title": "Data Engineer",
        "job_location": "Singapore",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-02-17 15:53:17",
        "company_name": "Lynx Analytics"
    },
    {
        "job_id": 625863,
        "job_title": "Data Engineer",
        "job_location": "Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-08-16 18:03:28",
        "company_name": "Eurofins"
    },
    {
        "job_id": 781558,
        "job_title": "Senior/Staff Data Engineer",
        "job_location": "Malaysia",
        "job_schedule_type": "Full-time",
        "salary_year_avg": "147500.0",
        "job_posted_date": "2023-02-01 23:58:43",
        "company_name": "Bosch Group"
    }
]

*/
