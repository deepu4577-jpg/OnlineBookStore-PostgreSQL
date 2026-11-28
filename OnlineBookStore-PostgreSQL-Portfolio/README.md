# OnlineBookStore — PostgreSQL Project

A PostgreSQL database project for an online bookstore, built and queried using pgAdmin 4.

## Database
Database name: `OnlineBookStore`

## Tables
- `books` — book details, genre, price, and stock
- `customers` — customer details and location
- `orders` — order date, quantity, amount, and relationships to books/customers

## Repository structure
```text
OnlineBookStore-PostgreSQL-Portfolio/
├── database/
│   ├── 01_table_structure.sql
│   ├── 02_basic_queries.sql
│   └── 03_advanced_queries.sql
├── screenshots/
├── README.md
└── .gitignore
```

## SQL topics demonstrated
SELECT, WHERE, BETWEEN, DISTINCT, ORDER BY, LIMIT, SUM, AVG, COUNT, GROUP BY, HAVING, JOIN, LEFT JOIN, and COALESCE.

## Important data-safety note
The SQL files in this repository are documentation and query examples. They do not contain `DROP TABLE` commands or data-inserting troubleshooting commands.

**Do not run the original setup/import script again on your existing database.** It contained `DROP TABLE IF EXISTS` statements, which would delete the existing table data if executed. The table-structure file here uses `CREATE TABLE IF NOT EXISTS` and is intended only as a reference or for a fresh database.

The CSV files and customer personal details are intentionally not included in this public repository. Do not publish real customer names, email addresses, or phone numbers.

## Run the queries
Connect pgAdmin 4 to the existing `OnlineBookStore` database, then run the queries in `02_basic_queries.sql` and `03_advanced_queries.sql` individually.

## Author
Deepanshu Kumar | B.Tech CSE
