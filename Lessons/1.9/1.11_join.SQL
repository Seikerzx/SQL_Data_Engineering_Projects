SELECT 
    COUNT(*) AS total_jobs,

FROM 
    job_postings_fact AS jpf;


SELECT
    jpf.job_id,
    jpf.job_title_short AS titulacion,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
 
FROM 
    job_postings_fact AS jpf
RIGHT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id;

