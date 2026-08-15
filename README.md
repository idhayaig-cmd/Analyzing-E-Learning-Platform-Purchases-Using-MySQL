# Analyzing-E-Learning-Platform-Purchases-Using-MySQL

## Project Overview

This project analyzes e-learning platform purchase data using MySQL. The platform sells digital courses to learners from different countries, and each learner can purchase multiple courses across different categories.

The analysis focuses on:

- Learner spending behavior.
- Course popularity.
- Category-level revenue.
- Learner purchasing patterns.
- Unpurchased courses.
- High-value and low-value learners.

The project demonstrates how SQL can be used to design a relational database, explore data using joins, and generate business insights through analytical queries.

---

## Project Objectives

- Create a relational database using MySQL.
- Design tables with primary keys and foreign keys.
- Insert sample learner, course, and purchase data.
- Use `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Analyze learner spending and course demand.
- Use aggregate functions such as `SUM()`, `COUNT()`, and `AVG()`.
- Apply subqueries and correlated subqueries.
- Use Common Table Expressions.
- Apply `CASE`, `IFNULL()`, and `COALESCE()`.
- Create a reusable database view.
- Generate meaningful business insights from purchase data.

---

## Tools and Technologies

- **Database:** MySQL
- **Language:** SQL
- **Platform:** MySQL Workbench / MySQL Command Line
- **Documentation:** Microsoft Word
- **Version Control:** GitHub

---

## Database Schema

The project contains three relational tables:

### 1. Learners Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| `learner_id` | INT | Primary Key | Unique identifier for each learner |
| `learner_name` | VARCHAR(100) | — | Name of the learner |
| `country` | VARCHAR(100) | — | Learner's country |
| `salary` | DECIMAL(10,2) | — | Learner salary |

### 2. Courses Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| `course_id` | INT | Primary Key | Unique identifier for each course |
| `course_name` | VARCHAR(100) | — | Name of the course |
| `category` | VARCHAR(50) | — | Course category |
| `price` | DECIMAL(10,2) | — | Price of the course |

### 3. Purchases Table

| Column | Data Type | Key | Description |
|---|---|---|---|
| `purchase_id` | INT | Primary Key | Unique identifier for each purchase |
| `learner_id` | INT | Foreign Key | References `learners.learner_id` |
| `course_id` | INT | Foreign Key | References `courses.course_id` |
| `quantity` | INT | — | Number of courses purchased |
| `total_amount` | DECIMAL(10,2) | — | Total purchase amount |
| `purchase_date` | DATE | — | Date of purchase |

---

## Entity Relationship Structure

```text
learners
---------
learner_id PK
learner_name
country
salary
     |
     | 1-to-many
     |
purchases
---------
purchase_id PK
learner_id FK
course_id FK
quantity
total_amount
purchase_date
     |
     | many-to-one
     |
courses
-------
course_id PK
course_name
category
price
```

## Key Insights

The analysis provides the following business insights:

- Learner spending can be compared across different countries.
- The most popular courses can be identified using purchase quantity.
- Course categories can be evaluated based on revenue and unique learners.
- Learners purchasing from multiple categories can be identified.
- Courses with no purchases can be reviewed for pricing, content, and marketing improvements.
- Learners can be segmented into High Value, Medium Value, and Low Value groups.
- Learners spending above the overall or country-level average can be identified.
- Replacing `NULL` values with zero produces cleaner analytical reports.
- The category performance view can support repeated reporting and future dashboards.

---

## Skills Demonstrated

- Relational database design.
- Primary and foreign key implementation.
- Data insertion and table modification.
- SQL joins.
- Filtering and sorting.
- Aggregate functions.
- Grouping with `GROUP BY` and `HAVING`.
- Subqueries.
- Correlated subqueries.
- Common Table Expressions.
- `CASE` expressions.
- `COALESCE()` and `IFNULL()`.
- SQL views.
- Business-oriented data analysis.
- Translating SQL results into business recommendations.

---

## Project Outcome

This project demonstrates how MySQL can transform raw e-learning purchase data into useful business insights related to learner spending, course demand, category performance, and customer behavior.

The project also provides a strong foundation for building future dashboards using Power BI or Excel.

---

## Author

**Idaya Gracy Jude**

Aspiring Data Analyst specializing in:

- SQL
- MySQL
- Excel
- Power BI
- Data cleaning
- Business analytics
- Medical billing and retail operations analysis
