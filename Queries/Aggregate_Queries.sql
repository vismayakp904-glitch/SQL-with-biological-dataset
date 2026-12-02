USE genedata;
-- Aggregate functions
SELECT COUNT(*) FROM genes;
SELECT COUNT(*) FROM disease;
SELECT COUNT(*) FROM mutations;
SELECT MIN(gene_id) FROM genes;
SELECT MAX(gene_id) FROM genes;
-- ORDER BY
SELECT * FROM genes ORDER BY gene_name ASC;
SELECT * FROM genes ORDER BY gene_id DESC;
-- GROUP BY
SELECT mutation_type, COUNT(*) FROM mutations GROUP BY mutation_type;
SELECT chromosome, COUNT(*) FROM genes GROUP BY chromosome;
-- HAVING
SELECT mutation_type, COUNT(*) FROM mutations GROUP BY mutation_type HAVING COUNT(*) > 5;
-- LIMIT
SELECT * FROM genes LIMIT 10;
SELECT * FROM genes LIMIT 10 OFFSET 5;