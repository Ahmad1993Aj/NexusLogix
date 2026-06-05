SET search_path TO nexus_ops;

INSERT INTO countries (country_id, country_name, currency_code, exchange_rate_to_usd)
VALUES ('DEU', 'Deutschland', 'EUR', 1.085000) ON CONFLICT DO NOTHING;

INSERT INTO locations (location_id, location_name, location_type, country_id, address)
VALUES (1, 'Zentrallager Frankfurt', 'Warehouse', 'DEU', 'Logistikring 4, Frankfurt') ON CONFLICT DO NOTHING;

INSERT INTO product_categories (category_id, category_name)
VALUES (1, 'Kühlwaren') ON CONFLICT DO NOTHING;

INSERT INTO products (sku, product_name, category_id, base_cost_usd, weight_kg)
VALUES ('SKU-COOL-01', 'Bio-Erdbeeren gefroren', 1, 12.50, 500.000) ON CONFLICT DO NOTHING;

INSERT INTO inventory (location_id, sku, quantity_on_hand)
VALUES (1, 'SKU-COOL-01', 150) ON CONFLICT DO NOTHING;

INSERT INTO sensor_logs (location_id, sensor_type, reading_value)
VALUES (1, 'Temperature', -18.50), (1, 'Temperature', -19.00);


SET search_path TO nexus_dwh;

INSERT INTO dim_time (time_key, full_date, calendar_year, calendar_quarter, calendar_month, month_name, calendar_week, day_of_week)
VALUES (20260605, '2026-06-05', 2026, 2, 6, 'Juni', 23, 'Freitag') ON CONFLICT DO NOTHING;