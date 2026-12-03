-- Active: 1795528633628@@pg-13a11122-kamwetiryan-a65c.i.aivencloud.com@13314@defaultdb
-- 1. Create a dedicated schema for the project
CREATE SCHEMA IF NOT EXISTS kenya_online_stores;

-- 2. Set it as the active schema for your current session
SET search_path TO kenya_online_stores;


CREATE TABLE IF NOT EXISTS kenya_online_stores.customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   VARCHAR(120) NOT NULL,
    gender      VARCHAR(20) NOT NULL,
    county      VARCHAR(60) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS kenya_online_stores.orders (
    order_id       INTEGER PRIMARY KEY,
    customer_id    INTEGER NOT NULL REFERENCES kenya_online_stores.customers(customer_id),
    order_date     DATE NOT NULL,
    product        VARCHAR(120) NOT NULL,
    category       VARCHAR(60) NOT NULL,
    amount         INTEGER NOT NULL CHECK (amount >= 0),
    payment_method VARCHAR(40) NOT NULL,
    status         VARCHAR(30) NOT NULL
);



-- Verfying the table and schema 

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'kenya_online_stores'
ORDER BY table_name;



-- To check the active schema and database connection details, you can run the following query:
SELECT
    inet_server_addr() AS server_ip,
    inet_server_port() AS server_port,
    current_database() AS active_db,
    current_user       AS active_user;


    