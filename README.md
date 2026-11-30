# Quick-Commerce Operations & Customer Analytics (SQL)

**An end-to-end SQL business intelligence project uncovering delivery bottlenecks, inventory shrinkage, marketing ROI, and customer churn signals across a multi-table Quick-Commerce database.**

---

### 1. Project Overview & Business Objective
Quick-commerce platforms operate on tight delivery windows and thin product margins. Acting as a Data Analyst, I explored a relational SQLite database covering **customers, orders, order items, products, warehouse inventory, delivery logistics, marketing campaigns, and customer feedback** to answer four core business questions:
1. **Delivery & Sentiment:** What are the primary causes of late deliveries, and how severely do delays hurt customer ratings?
2. **Products & Inventory:** Which product categories generate the most revenue, and how much money is lost to damaged stock?
3. **Marketing Efficiency:** Which acquisition channels deliver the highest Return on Ad Spend (ROAS)?

---

### 2. Database Schema (ERD)
![Database ERD](assets/erd_diagram.jpg)
![1_delivery rating result](assets/delivery_rating_results.jpg)
![2_Damaged stock results](assets/damaged_stock_loss.jpg)
![3_channel roas](assets/channel_roas.jpg)

---

### 3. Domain Analysis & Key Findings

#### Domain 1: Delivery Logistics & Customer Sentiment (`sql/01_delivery_and_sentiment.sql`)
* **SQL Skills Used:** Multi-table `INNER JOIN`, conditional filtering (`WHERE <>`), `AVG()`, `ROUND()`, and multi-column `GROUP BY`.
* **Findings:** 
  * Out of all deliveries, **[X]** were On Time, **[Y]** were Slightly Delayed, and **[Z]** were Significantly Delayed.
  * **[Top Delay Reason]** was the most frequent cause of delays, averaging **[X.XX]** minutes.
  * Customer ratings dropped from **[X.XX]/5** on On-Time orders down to **[X.XX]/5** on Significantly Delayed orders.

#### Domain 2: Product Margins & Inventory Loss (`sql/02_products_and_inventory.sql`)
* **SQL Skills Used:** Relational joins across `products`, `order_items`, and `inventoryNew`, revenue aggregations, and shrinkage loss calculation.
* **Findings:** 
  * **[Top Category]** led all categories with **₹[Amount]** in gross revenue across **[X]** units sold.
  * **[Highest Loss Category]** suffered the highest inventory shrinkage, losing **₹[Amount]** across **[X]** damaged units.

#### Domain 3: Marketing Channel Attribution & ROAS (`sql/03_marketing_roas.sql`)
* **SQL Skills Used:** Campaign aggregation and safe zero-division handling using `NULLIF()`.
* **Findings:** 
  * **[Top Channel]** achieved the highest Return on Ad Spend at **[X.XX]x** (generating **₹[Revenue]** from **₹[Spend]** spend), whereas **[Lowest Channel]** returned **[X.XX]x**.


### 4. Business Recommendations
1. **Fix Top Delay Bottlenecks:** Prioritize route and dispatch optimization around **[Top Delay Reason]** to protect customer ratings from dropping below **[X.XX]**.
2. **Audit High-Shrinkage Inventory:** Improve storage and packaging controls in **[Highest Loss Category]** to recover **₹[Amount]** in damaged-stock losses.
3. **Reallocate Ad Spend:** Shift marketing budget toward **[Top Channel]** where ROAS is highest.

---

### 5. Repository Structure
```text
quick-commerce-sql-analytics/
├── README.md                          # Case study summary, ERD, and key findings
├── assets/                            # ERD diagram and query output screenshots
└── sql/
    ├── 01_delivery_and_sentiment.sql  # Delivery delays vs. customer rating analysis
    ├── 02_products_and_inventory.sql  # Category revenue, margins & damaged stock loss
    ├── 03_marketing_roas.sql          # Marketing channel spend & ROAS evaluation
```

### Author
** B.Tech in Data Science & AI | IIT Guwahati**
