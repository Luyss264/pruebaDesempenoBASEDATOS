# EcoMarket Riwi

## Project overview

This project is a SQL database for Riwi Ecomarket. The goal is to organize the data and load it into PostgreSQL so it can be used for business queries.

The repository includes SQL scripts to create the schema, insert the data, and answer the requested queries.

## Technologies

- PostgreSQL
- Docker
- DBeaver

## Normalization

During normalization, the data was grouped into the appropriate tables and connected through foreign keys. The main parent tables are **eco_city**, **eco_category**, **eco_client**, and **eco_distribution_center**. The other tables depend on those relationships.

## Database schema


| Table | Description |
|-------|-------------|
| eco_distribution_center | Distribution centers |
| eco_category | Product categories |
| eco_city | Cities |
| eco_client | Clients |
| eco_product | Products (unit price + category) |
| eco_order | Orders (client, city, center, date) |
| eco_order_detail | Products and quantity of each order |
| eco_inventory | Stock per product and center |


## Setup

Run the following command to start the database:

```bash
docker compose up -d
```

Then connect with DBeaver using these settings:

| Setting | Value |
|---------|-------|
| Host | localhost |
| Port | 5433 |
| Database | db_jose_acevedo_puerta_de_oro |
| User | postgres |
| Password | postgres123 |


```bash
docker compose down -v && docker compose up -d
```

## Data loading

The data is loaded with SQL scripts already prepared for the database:

- [sql/02_load_data.sql](./sql/02_load_data.sql) — inserts all rows.

The data/ folder contains one CSV file per table that can also be imported with COPY or the DBeaver import wizard, for example:

```sql
\copy eco_city(city_name) FROM 'data/eco_city.csv' WITH (FORMAT csv, HEADER true);
```

## Author

**Name:** José Luis Acevedo Vargas <br>
**Clan:** Puerta de oro
