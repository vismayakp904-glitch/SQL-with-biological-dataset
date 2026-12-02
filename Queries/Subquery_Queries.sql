USE genedata;
-- Find genes associated with Breast Cancer
SELECT gene_name
FROM genes
WHERE gene_id IN (
    SELECT gene_id
    FROM gene_disease
    WHERE disease_id = (
        SELECT disease_id
        FROM disease
        WHERE disease_name = 'Breast Cancer'
    )
);
-- Find mutations belonging to BRCA1
SELECT *
FROM mutations
WHERE gene_id IN (
    SELECT gene_id
    FROM genes
    WHERE gene_name = 'BRCA1'
);
-- Find genes having more than 2 mutations
SELECT gene_name
FROM genes
WHERE gene_id IN (
    SELECT gene_id
    FROM mutations
    GROUP BY gene_id
    HAVING COUNT(*) > 2
);
-- Find diseases associated with BRCA1
SELECT disease_name
FROM disease
WHERE disease_id IN (
    SELECT disease_id
    FROM gene_disease
    WHERE gene_id = (
        SELECT gene_id
        FROM genes
        WHERE gene_name = 'BRCA1'
    )
);