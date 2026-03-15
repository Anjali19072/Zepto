# Zepto Product Data Analysis (SQL Project)

## Project Overview

This project performs **data exploration, cleaning, and analytical queries** on a Zepto product dataset using SQL.

The objective is to derive business insights such as:

* Product pricing patterns
* Discount analysis
* Inventory availability
* Revenue estimation
* Category-level insights

The analysis simulates real-world **e-commerce product analytics** for quick commerce platforms like Zepto.

---

## Database Schema

The dataset is stored in a table named `zepto` with the following structure:

| Column                 | Description                  |
| ---------------------- | ---------------------------- |
| sku_id                 | Unique product identifier    |
| category               | Product category             |
| name                   | Product name                 |
| mrp                    | Maximum Retail Price         |
| discountpercent        | Discount percentage          |
| availableQuantity      | Available stock quantity     |
| DiscountedSellingPrice | Selling price after discount |
| weightInGms            | Product weight               |
| outOfStock             | Stock availability flag      |
| quantity               | Product quantity             |

---

## Key Steps in the Project

### 1. Data Exploration

Initial analysis to understand dataset structure:

* Count total rows
* Preview sample records
* Identify NULL values
* Check distinct product categories
* Analyze stock availability
* Identify duplicate product names

---

### 2. Data Cleaning

Data quality improvements were performed:

* Removed products with invalid price (`MRP = 0`)
* Converted prices from **paise to rupees**
* Verified cleaned data

---

### 3. Business Analysis Queries

The following analytical questions were answered using SQL:

#### Top Discounted Products

Identify the **top 10 products with the highest discount percentage**.

#### High Value Out-of-Stock Products

Find expensive products (`MRP > 300`) that are currently **out of stock**.

#### Category Revenue Estimation

Calculate **estimated revenue per category** using:

Discounted Price × Available Quantity

#### Premium Products with Low Discount

Find products with:

* `MRP > 500`
* `Discount < 10%`

#### Categories with Highest Average Discount

Identify categories providing the **highest average discounts**.

#### Price Efficiency (Price per Gram)

Calculate **price per gram** for products weighing more than 100g.

This helps identify **best value products**.

#### Product Weight Classification

Products are grouped into:

* Low (< 1000g)
* Medium (< 5000g)
* Bulk (> 5000g)

#### Inventory Weight by Category

Compute **total inventory weight per category**.

---

## Technologies Used

* SQL
* PostgreSQL / MySQL compatible queries
* Data Analysis using SQL

---

## Project Structure

```id="proj1"
zepto-sql-analysis
│
├── Zepto project.sql
└── README.md
```

---

## Key Insights

The analysis helps answer important e-commerce questions such as:

* Which products offer the highest discounts
* Which expensive products are unavailable
* Which categories generate the most revenue
* Which products provide the best value for money

---

## Use Cases

This type of SQL analysis is commonly used in:

* E-commerce analytics
* Inventory management
* Pricing optimization
* Business intelligence reporting

---

## Author

Pavan Kumar Ulchi

---

## Future Improvements

* Build a dashboard using Power BI or Tableau
* Add SQL views for reporting
* Automate insights generation
* Integrate with Python for advanced analytics
