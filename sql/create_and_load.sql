-- Creates the customers table and loads the raw Kaggle CSV.
-- Run from the project root in Terminal:
--   psql -d ecommerce -f sql/01_create_and_load.sql

DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email                TEXT,
    address              TEXT,
    avatar               TEXT,
    time_on_app          NUMERIC(8, 2),
    time_on_website      NUMERIC(8, 2),
    length_of_membership NUMERIC(8, 2),
    yearly_amount_spent  NUMERIC(8, 2)
);

\copy customers (email, address, avatar, time_on_app, time_on_website, length_of_membership, yearly_amount_spent) FROM 'data/raw/ecommerce_customers.csv' WITH (FORMAT csv, HEADER true)

SELECT COUNT(*) AS loaded_rows FROM customers;