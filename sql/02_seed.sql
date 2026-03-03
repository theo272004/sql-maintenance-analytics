INSERT INTO assets(asset_id, asset_name, line, criticality) VALUES
(1,'Bomba P-101','Empaque 2','Alta'),
(2,'Compresor C-20','Mezcla 1','Alta'),
(3,'Transportador T-08','Empaque 2','Media');

INSERT INTO work_orders(wo_id, asset_id, wo_type, status, opened_at, closed_at, downtime_hours) VALUES
(1001,1,'CM','Cerrada','2026-01-04','2026-01-04',2.5),
(1002,1,'CM','Cerrada','2026-01-16','2026-01-16',1.8),
(1003,2,'CM','Cerrada','2026-01-20','2026-01-21',4.0),
(1004,3,'PM','Cerrada','2026-01-22','2026-01-22',0.0),
(1005,2,'CM','Abierta','2026-02-02',NULL,NULL);

INSERT INTO pm_plan(pm_id, asset_id, month_ref, planned, executed) VALUES
(1,1,'2026-01',2,2),
(2,2,'2026-01',2,1),
(3,3,'2026-01',1,1),
(4,1,'2026-02',2,1),
(5,2,'2026-02',2,0);
