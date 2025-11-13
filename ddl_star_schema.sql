-- Create warehouse / DB / schema (copy & paste into Snowflake worksheet)
CREATE WAREHOUSE IF NOT EXISTS BI_WH WAREHOUSE_SIZE = 'XSMALL' AUTO_SUSPEND = 300 AUTO_RESUME = TRUE;
CREATE DATABASE IF NOT EXISTS retail_db;
USE DATABASE retail_db;
CREATE SCHEMA IF NOT EXISTS analytics;
USE SCHEMA analytics;

-- Dimension: customers
CREATE OR REPLACE TABLE dim_customer (
  customer_key NUMBER AUTOINCREMENT,
  customer_id VARCHAR,
  customer_name VARCHAR,
  customer_email VARCHAR,
  customer_city VARCHAR,
  customer_state VARCHAR,
  customer_country VARCHAR,
  first_order_date DATE,
  last_order_date DATE,
  PRIMARY KEY (customer_key)
);

-- Dimension: products
CREATE OR REPLACE TABLE dim_product (
  product_key NUMBER AUTOINCREMENT,
  product_id VARCHAR,
  product_name VARCHAR,
  category VARCHAR,
  brand VARCHAR,
  unit_price NUMBER(18,2),
  PRIMARY KEY (product_key)
);

-- Dimension: regions
CREATE OR REPLACE TABLE dim_region (
  region_key NUMBER AUTOINCREMENT,
  region_id VARCHAR,
  region_name VARCHAR,
  country VARCHAR,
  PRIMARY KEY (region_key)
);

-- Fact: sales
CREATE OR REPLACE TABLE fact_sales (
  sales_key NUMBER AUTOINCREMENT,
  order_id VARCHAR,
  order_date DATE,
  customer_key NUMBER,
  product_key NUMBER,
  region_key NUMBER,
  quantity NUMBER,
  unit_price NUMBER(18,2),
  sales_amount NUMBER(18,2),
  profit NUMBER(18,2),
  created_at TIMESTAMP_LTZ DEFAULT CURRENT_TIMESTAMP()
);
