-- Datos ficticios. Esta tabla temporal dura solo durante la sesión.
CREATE TEMP TABLE demo_ofertas_65 AS
SELECT *
FROM (VALUES
    (102, 'Nova'),
    (103, 'Nova'),
    (105, 'Nova'),
    (104, 'Delta')
) AS datos(job_id, empresa);

-- 1. Una fila por oferta.
SELECT empresa, job_id
FROM demo_ofertas_65
ORDER BY empresa, job_id;

-- 2. Una fila por empresa, sin calcular un total.
SELECT empresa
FROM demo_ofertas_65
GROUP BY empresa
ORDER BY empresa;

-- 3. Una fila por empresa, con el total de ofertas del grupo.
SELECT empresa, COUNT(*) AS total
FROM demo_ofertas_65
GROUP BY empresa
ORDER BY total DESC, empresa;

-- Quitamos la tabla temporal para poder volver a ejecutar el ejemplo.
DROP TABLE temp.main.demo_ofertas_65;
