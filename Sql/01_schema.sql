CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS analytics.online_retail (
    transaction_id BIGSERIAL PRIMARY KEY,
    invoice_no TEXT NOT NULL,
    stock_code TEXT NOT NULL,
    description TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    invoice_date TIMESTAMP NOT NULL,
    unit_price NUMERIC(12, 3) NOT NULL CHECK (unit_price > 0),
    customer_id BIGINT NOT NULL,
    country TEXT NOT NULL,
    revenue NUMERIC(14, 3) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_online_retail_invoice_date
    ON analytics.online_retail (invoice_date);

CREATE INDEX IF NOT EXISTS idx_online_retail_customer_id
    ON analytics.online_retail (customer_id);