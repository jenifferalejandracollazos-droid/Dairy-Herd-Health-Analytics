-- 1. RENDIMIENTO PRODUCTIVO Y SALUD DE UBRE POR RAZA NEOZELANDESA
SELECT c.breed,
    COUNT(DISTINCT c.cow_id) AS total_cows,
    ROUND(AVG(m.daily_liters), 2) AS avg_daily_liters,
    ROUND(AVG(m.milk_solids_kg), 2) AS avg_milk_solids_kg,
    ROUND(AVG(m.scc), 0) AS avg_scc
FROM cows c
    JOIN milk_records_clean m ON c.cow_id = m.cow_id
GROUP BY c.breed
ORDER BY avg_milk_solids_kg DESC;          

-- 2. INCIDENCIA DE MASTITIS Y RIESGO SUBCLÍNICO POR NÚMERO DE LACTANCIA
SELECT 
    c.lactation_number,
    COUNT(DISTINCT c.cow_id) AS cows_in_group,
    SUM(CASE WHEN m.udder_status = 'Subclinical Risk' THEN 1 ELSE 0 END) AS subclinical_alerts,
    COUNT(DISTINCT h.event_id) AS clinical_mastitis_cases,
    ROUND(AVG(m.scc), 0) AS avg_scc
FROM cows c
JOIN milk_records_clean m 
    ON c.cow_id = m.cow_id
LEFT JOIN health_events h 
    ON m.cow_id = h.cow_id AND m.record_date = h.diagnosis_date
GROUP BY c.lactation_number
ORDER BY c.lactation_number ASC;

-- 3. IMPACTO ECONÓMICO TOTAL POR MASTITIS CLÍNICA (NZD) SEGÚN CUARTO MAMARIO
SELECT 
    h.affected_quarter,
    COUNT(h.event_id) AS total_cases,
    ROUND(SUM(h.treatment_cost_nzd), 2) AS antibiotic_cost_nzd,
    ROUND(SUM(m.milk_solids_kg * h.milk_withholding_days * 8.50), 2) AS discarded_milk_loss_nzd,
    ROUND(
        SUM(h.treatment_cost_nzd + (m.milk_solids_kg * h.milk_withholding_days * 8.50)), 
        2
    ) AS total_economic_loss_nzd
FROM health_events h
JOIN milk_records_clean m 
    ON h.cow_id = m.cow_id AND h.diagnosis_date = m.record_date
GROUP BY h.affected_quarter
ORDER BY total_economic_loss_nzd DESC;