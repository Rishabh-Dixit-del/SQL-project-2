# Retail Sales Analysis | SQL Server

A hands-on SQL project exploring retail transactions from a business analyst's point of view. I used SQL Server to prepare the dataset, check data quality, and answer questions about sales, customers, product categories, and shopping patterns.

The aim was to practise turning a raw transaction table into information that could support day-to-day retail decisions—not just to write queries for the sake of it.

## Project at a glance

- **Project:** Retail Sales Analysis
- **Database:** `SQL_Project_2`
- **Platform:** Microsoft SQL Server
- **Main table:** `Retail_Sales`
- **SQL file:** `Project2 SQL.sql`

## What I worked on

The analysis follows a simple workflow:

1. Create a database and a table for the retail transactions.
2. Load the source CSV into SQL Server.
3. Check the data for missing values and remove incomplete records.
4. Explore the dataset to understand its size, customer base, and product categories.
5. Write queries to answer practical sales and customer questions.

## Dataset structure

The `Retail_Sales` table contains transaction-level information:

| Column | Description |
|---|---|
| `transactions_id` | Unique transaction identifier and primary key |
| `sale_date` | Date of the transaction |
| `sale_time` | Time of the transaction |
| `customer_id` | Customer identifier |
| `gender` | Customer gender recorded in the dataset |
| `age` | Customer age |
| `category` | Product category |
| `quantiy` | Quantity purchased (column name as defined in the SQL table) |
| `price_per_unit` | Price per unit |
| `cogs` | Cost of goods sold |
| `total_sale` | Total transaction value |

## SQL work and business questions

### 1. Database and table setup
Created the `SQL_Project_2` database and a `Retail_Sales` table with fields for transaction, customer, product, timing, and sales information.

### 2. CSV import
Loaded the CSV using SQL Server's `BULK INSERT`. The script currently points to a local file path, so that path needs to be changed to the location of the CSV on your own computer before running the import.

### 3. Data quality checks
Checked the transaction table for `NULL` values across the key date, customer, product, quantity, cost, and sales fields. Records with missing values in those fields are then deleted from the table.

### 4. Exploratory analysis
Used basic queries to establish:
- The total number of sales records.
- The number of distinct customers.
- The product categories represented in the dataset.

### 5. Sales and customer analysis
The SQL file contains queries for the following questions:

| # | Business question | SQL concepts used |
|---:|---|---|
| 1 | Which transactions took place on 5 November 2022? | `WHERE`, date filtering |
| 2 | Which Clothing transactions in November 2022 had a quantity of at least 4? | Multiple filters, `BETWEEN` |
| 3 | What are the total sales and order counts by category? | `SUM()`, `COUNT()`, `GROUP BY` |
| 4 | What is the average age of customers buying from the Beauty category? | `AVG()`, filtering |
| 5 | Which transactions had a sale value above 1,000? | Conditional filtering |
| 6 | How many transactions are recorded for each gender within each category? | `COUNT()`, multi-column `GROUP BY` |
| 7 | Which month had the highest average transaction value in each year? | `YEAR()`, `MONTH()`, `AVG()`, `ROUND()`, `RANK()` |
| 8 | Who are the top five customers by total sales value? | `TOP`, `SUM()`, sorting |
| 9 | How many distinct customers purchased from each category? | `COUNT(DISTINCT ...)`, `GROUP BY` |
| 10 | How are transactions distributed across Morning, Afternoon, and Evening shifts? | CTE, `CASE`, `DATEPART()`, aggregation |

## SQL skills practised

- Database and table creation
- Importing CSV data with `BULK INSERT`
- Data quality checks and `DELETE`
- Filtering with `WHERE`, `BETWEEN`, and date conditions
- Aggregations: `COUNT()`, `SUM()`, and `AVG()`
- Grouping and sorting results
- Distinct counts
- Date and time functions: `YEAR()`, `MONTH()`, and `DATEPART()`
- Ranking with `RANK()` and window functions
- Common Table Expressions (CTEs)
- Conditional logic using `CASE`

## Running the project

1. Open SQL Server Management Studio (SSMS) and connect to your SQL Server instance.
2. Open `Project2 SQL.sql`.
3. Run the database creation and table creation statements.
4. Update the CSV path in the `BULK INSERT` statement to the path accessible to the SQL Server service account.
5. Run the import statement, then execute the data quality and analysis queries.

**Note:** The script uses SQL Server syntax. The quantity column is named `quantiy` in the original table definition and queries; keep that spelling when running the script unless you also update the column name throughout the SQL file.

## What this project demonstrates

This project shows how I approach a small retail dataset in SQL: first making the data usable, then checking its structure, and finally using grouped and time-based analysis to answer business questions. It gave me practical experience with the SQL patterns commonly used in reporting and entry-level data analytics work.

## Author

**Rishabh Dixit**

I'm building my skills in SQL and data analytics, with a focus on turning operational and sales data into clear business insights. Feedback and suggestions are welcome.
