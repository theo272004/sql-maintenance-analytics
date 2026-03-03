-- 1) MTTR por activo (solo correctivos cerrados)
SELECT a.asset_name,
       ROUND(AVG(w.downtime_hours),2) AS mttr_hours
FROM work_orders w
JOIN assets a ON a.asset_id = w.asset_id
WHERE w.wo_type='CM' AND w.status='Cerrada'
GROUP BY a.asset_name
ORDER BY mttr_hours DESC;

-- 2) Top activos con más fallas correctivas
SELECT a.asset_name,
       COUNT(*) AS cm_events
FROM work_orders w
JOIN assets a ON a.asset_id = w.asset_id
WHERE w.wo_type='CM'
GROUP BY a.asset_name
ORDER BY cm_events DESC;

-- 3) Cumplimiento PM por mes
SELECT month_ref,
       SUM(executed)*1.0 / NULLIF(SUM(planned),0) AS pm_compliance
FROM pm_plan
GROUP BY month_ref
ORDER BY month_ref;

-- 4) Backlog abierto por criticidad
SELECT a.criticality,
       COUNT(*) AS open_wo
FROM work_orders w
JOIN assets a ON a.asset_id = w.asset_id
WHERE w.status='Abierta'
GROUP BY a.criticality;
