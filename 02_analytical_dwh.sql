-- Erstellung der analytischen Data-Warehouse-Umgebung
CREATE SCHEMA IF NOT EXISTS nexus_dwh;
SET search_path TO nexus_dwh;

-- 1. Dimension: Zeitstruktur
CREATE TABLE IF NOT EXISTS dim_time (
    time_key INT PRIMARY KEY, -- Format: YYYYMMDD
    full_date DATE NOT NULL,
    calendar_year INT NOT NULL,
    calendar_quarter INT NOT NULL,
    calendar_month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    calendar_week INT NOT NULL,
    day_of_week VARCHAR(20) NOT NULL
);

-- 2. Dimension: Denormalisierte Produkte
CREATE TABLE IF NOT EXISTS dim_products (
    product_key SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    base_cost_usd DECIMAL(15, 2) NOT NULL,
    weight_kg DECIMAL(10, 3) NOT NULL
);

-- 3. Dimension: Denormalisierte Standorte
CREATE TABLE IF NOT EXISTS dim_locations (
    location_key SERIAL PRIMARY KEY,
    location_id INT NOT NULL,
    location_name VARCHAR(150) NOT NULL,
    location_type VARCHAR(50) NOT NULL,
    country_name VARCHAR(100) NOT NULL,
    currency_code VARCHAR(3) NOT NULL,
    exchange_rate_to_usd DECIMAL(12, 6) NOT NULL
);

-- 4. Zentrale Faktentabelle des Gesamtsystems
CREATE TABLE IF NOT EXISTS fact_inventory_snapshots (
    snapshot_key BIGSERIAL PRIMARY KEY,
    time_key INT NOT NULL,
    product_key INT NOT NULL,
    location_key INT NOT NULL,
    quantity_on_hand INT NOT NULL,
    inventory_value_usd DECIMAL(18, 2) NOT NULL,
    average_sensor_temperature DECIMAL(10, 2),
    active_alerts_count INT DEFAULT 0,
    FOREIGN KEY (time_key) REFERENCES dim_time(time_key),
    FOREIGN KEY (product_key) REFERENCES dim_products(product_key),
    FOREIGN KEY (location_key) REFERENCES dim_locations(location_key)
);

