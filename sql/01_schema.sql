CREATE TABLE assets (
  asset_id INTEGER PRIMARY KEY,
  asset_name TEXT NOT NULL,
  line TEXT,
  criticality TEXT
);

CREATE TABLE work_orders (
  wo_id INTEGER PRIMARY KEY,
  asset_id INTEGER,
  wo_type TEXT,
  status TEXT,
  opened_at TEXT,
  closed_at TEXT,
  downtime_hours REAL,
  FOREIGN KEY(asset_id) REFERENCES assets(asset_id)
);

CREATE TABLE pm_plan (
  pm_id INTEGER PRIMARY KEY,
  asset_id INTEGER,
  month_ref TEXT,
  planned INTEGER,
  executed INTEGER,
  FOREIGN KEY(asset_id) REFERENCES assets(asset_id)
);
