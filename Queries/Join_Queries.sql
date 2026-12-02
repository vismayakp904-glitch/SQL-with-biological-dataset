USE genedata;
-- INNER JOIN: Genes and mutations
SELECT genes.gene_name, mutations.mutation_type, mutations.mutation_details
FROM genes
INNER JOIN mutations
ON genes.gene_id = mutations.gene_id;
-- LEFT JOIN
SELECT genes.gene_name, mutations.mutation_type
FROM genes
LEFT JOIN mutations
ON genes.gene_id = mutations.gene_id;
-- RIGHT JOIN
SELECT genes.gene_name, mutations.mutation_type
FROM genes
RIGHT JOIN mutations
ON genes.gene_id = mutations.gene_id;
-- JOIN ALL FOUR TABLES (without disease description)
SELECT genes.gene_id, genes.gene_name, genes.organism, genes.chromosome, mutations.mutation_id, mutations.mutation_type, mutations.mutation_details, disease.disease_id, disease.disease_name
FROM genes
INNER JOIN mutations
ON genes.gene_id = mutations.gene_id
INNER JOIN gene_disease
ON genes.gene_id = gene_disease.gene_id
INNER JOIN disease
ON gene_disease.disease_id = disease.disease_id;