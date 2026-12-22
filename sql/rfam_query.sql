SELECT
    fr.rfam_acc,
    fr.rfamseq_acc,
    fr.seq_start,
    fr.seq_end
FROM full_region fr
JOIN rfamseq rf ON fr.rfamseq_acc = rf.rfamseq_acc
JOIN taxonomy tx ON rf.ncbi_id = tx.ncbi_id
WHERE tx.ncbi_id = 10116
  AND fr.is_significant = 1
LIMIT 20;
-- Jenkins CI test
