WITH tb_cand AS (

    SELECT DISTINCT(SQ_CANDIDATO),
        SG_UF,
        DS_CARGO,
        NM_PARTIDO,
        DT_NASCIMENTO,
        DS_GENERO,
        DS_GRAU_INSTRUCAO,
        DS_ESTADO_CIVIL,
        DS_COR_RACA,
        DS_OCUPACAO	

    FROM tb_candidaturas
)

SELECT DISTINCT(SQ_CANDIDATO),
       SUM(CAST(REPLACE(VR_BEM_CANDIDATO, ',', '.') AS DECIMAL)) AS total_bens



FROM tb_bens
GROUP BY 1