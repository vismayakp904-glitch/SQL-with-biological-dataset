USE genedata;
-- SELECT
SELECT * FROM genes;
SELECT gene_name FROM genes;
SELECT gene_name, chromosome FROM genes;
-- DISTINCT
SELECT DISTINCT organism FROM genes;
SELECT DISTINCT chromosome FROM genes;
-- WHERE
SELECT * FROM genes WHERE gene_name = 'BRCA1';
SELECT * FROM genes WHERE organism = 'Homo sapiens';
SELECT * FROM genes WHERE gene_id > 1000;
SELECT * FROM genes WHERE gene_id != 672;
SELECT * FROM genes WHERE gene_id BETWEEN 1000 AND 5000;
-- LIKE
SELECT * FROM genes WHERE gene_name LIKE 'B%';
SELECT * FROM genes WHERE gene_name LIKE '%A%';
-- IN
SELECT * FROM mutations WHERE mutation_type IN ('Deletion', 'Substitution');
-- AND, OR, NOT
SELECT * FROM genes WHERE organism = 'Homo sapiens' AND chromosome = '17';
SELECT * FROM mutations WHERE mutation_type = 'Deletion' OR mutation_type = 'Amplification';
SELECT * FROM genes WHERE NOT organism = 'Homo sapiens';