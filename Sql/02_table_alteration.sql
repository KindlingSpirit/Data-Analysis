-- To alter the already created table to include more decimal places
-- Also altered the schema.sql file but that is for future creations
ALTER TABLE analytics.online_retail 
ALTER COLUMN unit_price TYPE NUMERIC(10, 3),
ALTER COLUMN revenue TYPE NUMERIC(14,3);