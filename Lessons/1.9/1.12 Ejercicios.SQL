--6.1
SELECT 
column_name,data_type
FROM information_schema.columns
WHERE table_catalog = 'data_jobs'
    AND table_name = 'company_dim'
ORDER BY ordinal_position;

--6.2

DESCRIBE company_dim;

--6.3 
SELECT 
COUNT(*) AS total_columns,
COUNT(DISTINCT job_id )
FROM job_postings_fact;

SELECT 
COUNT(*) AS total_columns,
COUNT(DISTINCT job_id )
FROM skills_job_dim;

SELECT job_id, skill_id, COUNT(*) AS veces
FROM skills_job_dim
GROUP BY job_id, skill_id
HAVING COUNT(*) > 1;

--6.4
    SELECT 
     job_id, job_title_short, cd.name
     FROM job_postings_fact AS jpf
     LEFT JOIN company_dim AS cd
        ON jpf.company_id = cd.company_id
        LIMIT 10;

--6.5
SELECT 
     jpf.company_id,
    cd.name,
    LIST(jpf.job_id ORDER BY jpf.job_id) AS ofertas_del_grupo,
    COUNT(*) AS total
    FROM job_postings_fact AS jpf
   LEFT JOIN company_dim AS cd 
    USING (company_id)
    WHERE job_title_short ='Data Engineer' AND job_country = 'United States'
    GROUP BY cd.name,jpf.company_id
    ORDER BY total DESC
    LIMIT 10;

--6.6 

    SELECT
    sd.*
    FROM job_postings_fact AS jpf
        LEFT JOIN skills_job_dim as sk
        ON jpf.job_id = sk.job_id
    LEFT JOIN skills_dim AS sd
        ON sk.skill_id = sd.skill_id
    WHERE jpf.job_id = 4594;

-- 6.7
     SELECT
     COUNT(*),
     sd.skills
    FROM job_postings_fact AS jpf
        LEFT JOIN skills_job_dim as sk
        ON jpf.job_id = sk.job_id
    LEFT JOIN skills_dim AS sd
        ON sk.skill_id = sd.skill_id
    WHERE job_title_short ='Data Engineer'
    GROUP BY sd.skills
    ORDER BY COUNT(*) DESC
    LIMIT 10

    ;


--6.8
    SELECT
     COUNT(*)
    
    FROM job_postings_fact AS jpf
        INNER JOIN skills_job_dim as sk
        ON jpf.job_id = sk.job_id
    INNER JOIN skills_dim AS sd
        ON sk.skill_id = sd.skill_id;

    
--6.8 TIENE  MENOS XQ el iner solo muestra donde no hay nulls y hay datos completos

--6.9  
    SELECT
        COUNT(*)
     FROM job_postings_fact AS jpf
    LEFT JOIN skills_job_dim as sk
        ON jpf.job_id = sk.job_id
    LEFT JOIN skills_dim AS sd
        ON sk.skill_id = sd.skill_id
     WHERE sk.job_id IS NULL;

--6.10
EXPLAIN ANALYZE
    SELECT
    MEDIAN(jpf.salary_year_avg) AS Mediana_salario,
    COUNT(jpf.salary_year_avg) AS ofertas_con_salario,
    sd.skill_id,
    sd.skills
      FROM job_postings_fact AS jpf
    LEFT JOIN skills_job_dim as sk
        ON jpf.job_id = sk.job_id
    LEFT JOIN skills_dim AS sd
        ON sk.skill_id = sd.skill_id
    WHERE job_title_short='Data Engineer' 
    GROUP BY sd.skill_id, sd.skills,
        HAVING COUNT(jpf.salary_year_avg) >= 100
    ORDER BY Mediana_salario DESC;
-- 6.11 pues veo una tabla que se va mostrando  desarrolado como dices de abajo hacia rriba pero no se quedbo enteder de aca asi comoc aul tardo 
--mas