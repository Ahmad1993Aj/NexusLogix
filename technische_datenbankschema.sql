-- Erstellung der globalen Operations-Umgebung
create schema if not Exists nexus_ops;
set search_path to nexus_ops;

-- 1. Geografische Basis:
create table if not exists countries (
	country_id varchar(3) primary key, -- ISO wie DEU, USA
	country_name varchar(100) not null,
	currency_code varchar(3),
	exchange_rate_to_usd decimal(12,6) -- wichtig für die Finanzanalyse
);

create table if not exists locations(
	location_id serial primary key,
	location_name varchar(150) not null,
	location_type varchar(50),
	country_id varchar(3),
	address text,
	foreign key(country_id) references countries(country_id)
	
);

-- Tabellen für das waren-Inventar:
create table if not exists product_categories(
	category_id serial Primary key,
	category_name varchar(100) unique
);


-- Tabellen für das produkt
create table if not exists products(
	sku varchar(50) primary key, -- stock keeping unit
	product_name varchar(200) not null,
	category_id int,
	base_cost_usd decimal(15,2),
	weight_kg decimal(10,3),
	foreign key(category_id) references product_categories(category_id)
);

-- Tabellen fuer Operative Bestandsführung:
create table if not exists inventory(
	inventory_id serial primary key,
	location_id int,
	sku varchar(50),
	quantity_on_hand int default 0,
	last_updated timestamp default current_timestamp,
	foreign key(location_id) references locations(location_id),
	foreign key(sku) references products(sku),
	CONSTRAINT prsitive_stock check (quantity_on_hand>=0)
);


-- modul 2 tabllen erweitern:

-- 1. tab für die IOT sensor- Telemetrie( time series daten):
create table if not exists sensor_logs(
	log_id Bigserial primary key,
	location_id int,
	sensor_type varchar(50),
	reading_value decimal(10,2),
	logged_at timestamp default current_timestamp,
	foreign key(location_id) references locations(location_id)
);

-- 2. automatisierte Bestandalame:
CREATE TABLE IF NOT EXISTS inventory_alerts (
    alert_id SERIAL PRIMARY KEY,
    sku VARCHAR(50),
    location_id INT,
    alert_type VARCHAR(50), -- 'Low Stock', 'Overstock', 'Expiry'
    threshold_value INT,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (sku) REFERENCES products(sku),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- 3. Dynamische Personalzuweisung:
CREATE TABLE IF NOT EXISTS warehouse_staff (
    staff_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    location_id INT,
    specialization VARCHAR(50), -- 'Forklift', 'Picker', 'QA'
    current_status VARCHAR(20) DEFAULT 'Available', -- 'Busy', 'Available', 'On Leave'
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- 4. Aufgabensteuerung (Task Management)
CREATE TABLE IF NOT EXISTS warehouse_tasks (
    task_id SERIAL PRIMARY KEY,
    staff_id INT,
    location_id INT,
    task_description TEXT,
    priority INT CHECK (priority BETWEEN 1 AND 5),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    FOREIGN KEY (staff_id) REFERENCES warehouse_staff(staff_id),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);


