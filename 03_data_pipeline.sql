-- Aktivierung des analytischen Namensraums
SET search_path TO nexus_dwh;

-- STEP 1: Vorbereitung der kalendarischen Zeit-Dimension (Beispiel-Tag)
INSERT INTO nexus_dwh.dim_time (time_key, full_date, calendar_year, calendar_quarter, calendar_month, month_name, calendar_week, day_of_week)
VALUES (20260605, '2026-06-05', 2026, 2, 6, 'Juni', 23, 'Freitag')
ON CONFLICT (time_key) DO NOTHING;

-- STEP 2: Extraktion und Transformation der Produkt-Dimension
INSERT INTO nexus_dwh.dim_products (sku, product_name, category_name, base_cost_usd, weight_kg)
SELECT 
    p.sku, 
    p.product_name, 
    COALESCE(c.category_name, 'Nicht kategorisiert') AS category_name, 
    p.base_cost_usd, 
    p.weight_kg
FROM nexus_ops.products p
LEFT JOIN nexus_ops.product_categories c ON p.category_id = c.category_id
ON CONFLICT DO NOTHING;

-- STEP 3: Extraktion und Transformation der Standort-Dimension
INSERT INTO nexus_dwh.dim_locations (location_id, location_name, location_type, country_name, currency_code, exchange_rate_to_usd)
SELECT 
    l.location_id, 
    l.location_name, 
    l.location_type, 
    c.country_name, 
    c.currency_code, 
    c.exchange_rate_to_usd
FROM nexus_ops.locations l
JOIN nexus_ops.countries c ON l.country_id = c.country_id
ON CONFLICT DO NOTHING;

-- STEP 4: Aggregation und Laden der zentralen Faktentabelle
INSERT INTO nexus_dwh.fact_inventory_snapshots (
    time_key, 
    product_key, 
    location_key, 
    quantity_on_hand, 
    inventory_value_usd, 
    average_sensor_temperature, 
    active_alerts_count
)
SELECT 
    20260605 AS time_key, -- Referenz auf dim_time
    dp.product_key,
    dl.location_key,
    i.quantity_on_hand,
    (i.quantity_on_hand * dp.base_cost_usd) AS inventory_value_usd, -- Berechnung des Inventarwerts
    (
        SELECT AVG(s.reading_value) 
        FROM nexus_ops.sensor_logs s 
        WHERE s.location_id = dl.location_id 
          AND s.sensor_type = 'Temperature'
    ) AS average_sensor_temperature, -- Aggregierte IoT-Sensordaten
    (
        SELECT COUNT(*) 
        FROM nexus_ops.inventory_alerts a 
        WHERE a.location_id = dl.location_id 
          AND a.sku = i.sku 
          AND a.is_active = TRUE
    ) AS active_alerts_count -- Aktive Alarmzustände
FROM nexus_ops.inventory i
JOIN nexus_dwh.dim_products dp ON i.sku = dp.sku
JOIN nexus_dwh.dim_locations dl ON i.location_id = dl.location_id;