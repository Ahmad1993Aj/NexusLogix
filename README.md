# NexusLogix: Global Supply Chain Intelligence Suite

An enterprise-grade hybrid database system combining a highly responsive operational logistics environment (OLTP) with an analytical Data Warehouse architecture (OLAP) based on a Star Schema.

## System Architecture & Data Pipeline
This project demonstrates the physical and logical separation of real-time transactional processing and historical data analytics to ensure optimal system performance.

* **Operational Layer (`nexus_ops`):** Optimized for low-latency write operations handling global locations, live stock updates, task management, and continuous IoT telemetry feeds.
* **Analytical Layer (`nexus_dwh`):** Optimized for high-performance read queries and Business Intelligence reporting, utilizing heavily denormalized tables in a Star Schema.
* **ETL Pipeline:** Automates data extraction, aggregates IoT sensor metrics into daily averages, and dynamically computes financial KPIs.

## Installation
1. Create a PostgreSQL database named `NexusLogix`.
2. Execute the initialization scripts in numerical order (`01_operational_core.sql` through `03_data_pipeline.sql`).
3. Set your execution path via `SET search_path TO nexus_dwh;` to run complex analytical reports.

---------------------------------------------------------------------------
# NexusLogix: Global Supply Chain Intelligence Suite

Ein hybrides Enterprise-Datenbanksystem, das eine hochverfügbare operative Logistikumgebung (OLTP) mit einer analytischen Data-Warehouse-Architektur (OLAP) im Star-Schema kombiniert.

## Systemarchitektur & Datenpipeline
Das Projekt demonstriert die physische und logische Trennung zwischen transaktionaler Echtzeit-Verarbeitung und historisierter Langzeit-Analyse zur Vermeidung von Performance-Engpässen.

* **Operative Ebene (`nexus_ops`):** Optimiert für schnelle Schreibzugriffe von globalen Standorten, Echtzeit-Bestandsänderungen, Aufgabensteuerungen und kontinuierliche IoT-Sensortelemetrien.
* **Analytische Ebene (`nexus_dwh`):** Optimiert für hochperformante, lesende Abfragen und Business-Intelligence-Berichte auf Basis radikal denormalisierter Tabellenstrukturen.
* **ETL-Pipeline:** Automatisiert die Datenextraktion, aggregiert IoT-Sensormesswerte zu Tagesdurchschnitten und berechnet finanzielle Kennzahlen dynamisch.

## Installation
1. Erstellen Sie eine PostgreSQL-Datenbank namens `NexusLogix`.
2. Führen Sie die SQL-Skripte in der nummerierten Reihenfolge aus (`01_...` bis `03_...`).
3. Verwenden Sie den Befehl `SET search_path TO nexus_dwh;`, um komplexe analytische Reports auszuführen.

------------------------------------------------

# NexusLogix: Global Supply Chain Intelligence Suite

نظام قواعد بيانات مؤسسي هجين يجمع بين بيئة لوجستية تشغيلية عالية الكفاءة (OLTP) وبنية مستودع بيانات تحليلي (OLAP) تعتمد على مخطط النجمة (Star Schema).

## بنية النظام ومسار البيانات (ETL Pipeline)
يجسد هذا المشروع الفصل المادي والمنطقي بين المعالجة التشغيلية الفورية والتحليلات التاريخية طويلة المدى لتجنب اختناقات الأداء في الأنظمة الحية.

* **الطبقة التشغيلية (`nexus_ops`):** مهيأة لعمليات الكتابة السريعة لإدارة المواقع العالمية، وتحديثات المخزون المباشرة، وإدارة المهام، والتدفق المستمر لبيانات مستشعرات إنترنت الأشياء (IoT).
* **الطبقة التحليلية (`nexus_dwh`):** مهيأة للاستعلامات التحليلية عالية الأداء وتقارير ذكاء الأعمال (BI) باستخدام جداول مسطحة ومبسطة.
* **مسار البيانات (ETL):** أتمتة استخراج البيانات، وتحويل قراءات المستشعرات إلى معدلات يومية، وحساب مؤشرات الأداء المالي ديناميكيًا.

## التثبيت والتشغيل
1. أنشئ قاعدة بيانات PostgreSQL باسم `NexusLogix`.
2. قم بتنفيذ البرامج النصية (SQL Scripts) بالترتيب الرقمي المحدد.
3. استخدم الأمر `SET search_path TO nexus_dwh;` لبدء تشغيل التقارير التحليلية المعقدة.
