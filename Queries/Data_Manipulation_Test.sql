USE genedata;
-- INSERT
INSERT INTO genes (gene_id, gene_name, organism, chromosome)
VALUES (999999, 'TEST1', 'Test Organism', '1');
-- UPDATE
UPDATE genes
SET chromosome = '2'
WHERE gene_id = 999999;
-- DELETE
DELETE FROM genes
WHERE gene_id = 999999;