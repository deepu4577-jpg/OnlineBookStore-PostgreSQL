# Online Book Store Database | PostgreSQL

A relational database project for an online bookstore, created with **PostgreSQL** and managed using **pgAdmin 4**. The project stores book, customer, and order information and demonstrates practical SQL queries for retrieving and analysing bookstore data.

## Project Overview

The database is named `OnlineBookStore` and contains three related tables:

| Table | Purpose |
|---|---|
| `books` | Stores book titles, authors, genres, publication years, prices, and stock levels. |
| `customers` | Stores customer details and location information. |
| `orders` | Stores order dates, quantities, order amounts, and references to customers and books. |

## Database Relationships

- `orders.customer_id` references `customers.customer_id`.
- `orders.book_id` references `books.book_id`.
- A customer can place multiple orders.
- A book can appear in multiple orders.

## Tech Stack

- **Database:** PostgreSQL
- **Database tool:** pgAdmin 4
- **Language:** SQL
- **Version control:** Git and GitHub

## Repository Structure

```text
OnlineBookStore-PostgreSQL/
├── database/
│   ├── 01_table_structure.sql
│   ├── 02_basic_queries.sql
│   └── 03_advanced_queries.sql
├── screenshot/
├── README.md
└── .gitignore
```

## Database Screenshots

### Books Table Preview

The books table contains book IDs, titles, authors, genres, publication years, prices, and stock quantities.

![Books table preview](screenshot/Screenshot%202026-11-28%20235024.png)

## SQL Work Covered

### Basic Queries
- Filtering books by genre and publication year
- Filtering customers by country
- Retrieving orders within a date range
- Calculating total book stock and total revenue
- Finding the highest-priced and lowest-stock books
- Listing distinct genres
- Filtering orders by quantity and order amount

### Advanced Queries
- Total quantity of books sold by genre
- Average price for a selected genre
- Customers with at least two orders
- Most frequently ordered book
- Top three highest-priced books in a genre
- Quantity of books sold by each author
- Customer spending and city-based order analysis
- Customer with the highest total order amount
- Estimated remaining stock after orders

## Setup and Usage

### If you already have the database
1. Open pgAdmin 4 and connect to your existing `OnlineBookStore` database.
2. Open Query Tool.
3. Run the queries from `database/02_basic_queries.sql` or `database/03_advanced_queries.sql` as needed.

### If setting up a fresh database
1. Create a database named `OnlineBookStore`.
2. Connect to that database in pgAdmin 4.
3. Run `database/01_table_structure.sql` to create the tables.
4. Import data into `books` and `customers` before importing `orders`, so the foreign-key references can be satisfied.
5. Run the basic and advanced query files.

> **Important:** Do not rerun an old setup script containing `DROP TABLE IF EXISTS` against a database whose data you want to keep. The table-structure file in this repository is provided as a schema reference and does not contain table-drop commands.

## Notes on the Analysis

- The advanced stock query calculates `stock - ordered quantity`. It assumes the `books.stock` value represents stock before the listed orders are fulfilled.
- The city spending query in the advanced SQL file filters individual orders by their `total_amount`; it does not calculate each customer's lifetime spending.
- The CSV source files are not included in this public repository. Avoid publishing real customer names, email addresses, phone numbers, or other personal information.

## Author

**Deepanshu Kumar**  
B.Tech — Computer Science and Engineering
