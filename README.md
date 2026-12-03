# Kenya Online Stores — SQL Practice Project

This is a standalone PostgreSQL project built around a fictional Kenyan online store (`kenya_online_stores`). I hosted the database on Aiven (`defaultdb`) and used it to practice schema design, foreign keys, CSV data imports, and writing clean SQL queries from scratch.

Instead of keeping everything in one flat spreadsheet, the data is split into two related tables (`customers` and `orders`) inside a dedicated schema, and `queries.sql` walks through 15 practical questions about sales, customers, and payment habits across Kenya.

## What's Inside

```text
kenya_online_stores/
├── data/
│   ├── customers.csv       # 120 customer profiles
│   └── orders.csv          # 500 order records
├── schema.sql              # Creates the schema, tables, constraints, and sanity checks
├── queries.sql             # My SQL solutions for questions Q1 through Q15
└── README.md               # Project notes and setup steps
```

## Database Setup (`kenya_online_stores`)

Everything lives inside a custom schema called `kenya_online_stores` so the tables stay organized and separate from anything else in `defaultdb`.

### How the Tables Connect

```text
kenya_online_stores.customers               kenya_online_stores.orders
-----------------------------               --------------------------
customer_id (PK) <--------------------+     order_id (PK)
full_name                             +---- customer_id (FK)
gender                                      order_date
county                                      product
signup_date                                 category
                                            amount (CHECK >= 0)
                                            payment_method
                                            status
```

### Table Breakdown

* **`customers` (120 rows):** Holds basic customer details—`customer_id`, `full_name`, `gender`, `county`, and `signup_date`.
* **`orders` (500 rows):** Tracks every purchase—`order_id`, `customer_id` (linked back to `customers`), `order_date`, `product`, `category`, `amount` in KES, `payment_method` (`M-Pesa`, `Cash`, `Airtel Money`, `Card`), and `status` (`Completed`, `Pending`, `Cancelled`).

## How to Run This Yourself

### 1. Create the Schema and Tables

Connect to your PostgreSQL database (`defaultdb` with SSL enabled) using DBeaver, VS Code, or `psql`, and run `schema.sql`. This sets up the `kenya_online_stores` schema, builds both tables, and runs a quick check to verify your connection and table names.

### 2. Import the CSV Files

Because `orders` has a foreign key pointing to `customers`, **you have to load `customers.csv` first**—otherwise PostgreSQL will reject the orders.

* **In DBeaver:**
  1. Open `defaultdb` -> `Schemas` -> `kenya_online_stores` -> `Tables`.
  2. Right-click **`customers`** -> **Import Data** -> **CSV** -> select `data/customers.csv` and finish the wizard (uncheck *Truncate target table* if you're just appending).
  3. Do the exact same thing for **`orders`** using `data/orders.csv`.

* **In `psql`:**
  ```sql
  \copy kenya_online_stores.customers FROM 'data/customers.csv' WITH (FORMAT csv, HEADER true);
  \copy kenya_online_stores.orders FROM 'data/orders.csv' WITH (FORMAT csv, HEADER true);
  ```

### 3. Check That Everything Loaded

Run this quick count check before running the main queries:

```sql
SELECT
    (SELECT COUNT(*) FROM kenya_online_stores.customers) AS customers_count,
    (SELECT COUNT(*) FROM kenya_online_stores.orders)    AS orders_count;
```

You should see `120` customers and `500` orders.

## What `queries.sql` Covers

`queries.sql` answers 15 questions ranging from basic `SELECT` statements to multi-table joins:

* **Filtering & Sorting (Q1–Q5):** Pulling customer lists, filtering for Nairobi customers, finding orders over KES 5,000, grabbing the top 5 biggest orders, and filtering for completed M-Pesa payments.
* **Totals & Averages (Q6–Q9):** Counting distinct counties (`12`), total orders (`500`), total order value (`KES 903,400`), and the average order size (`KES 1,806.80`).
* **Grouping & `HAVING` (Q10–Q13):** Breaking down orders by payment method and status, counting customers per county, and using `HAVING` to find counties with more than 10 customers.
* **Joins & Customer Spend (Q14–Q15):** Joining `orders` with `customers` to see who bought what, and using a `LEFT JOIN` with `COALESCE` to calculate total spending per customer (grouping by `customer_id` as well as `full_name` so two people with the same name don't get merged).

## A Few Findings From the Data

* **M-Pesa dominates:** Out of 500 orders, 350 were paid via M-Pesa (and 225 of those are already `Completed`).
* **Completed vs. Unfinished orders:** `Completed` orders bring in **KES 648,735** across 325 orders, while `Pending` (KES 137,775) and `Cancelled` (KES 116,890) make up the rest.
* **Most active counties:** Kilifi (16), Mombasa (16), Kakamega (15), Uasin Gishu (12), Kisumu (11), and Meru (11) all have more than 10 registered customers.
* **Biggest orders & top customer:** A *Sufuria Set* holds the single largest order at **KES 17,750** (`order_id = 434`), and **Simiyu Langat** (`customer_id = 43`) is the highest overall spender at **KES 35,485**.

## Ideas for Later

* Add a second script (`advanced_queries.sql`) using CTEs and window functions like `RANK()` to rank top products per category or track monthly sales trends.
* Add indexes on `orders(customer_id)` and `orders(status)` to speed up joins and status filters.