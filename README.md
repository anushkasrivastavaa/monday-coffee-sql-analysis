# Monday Coffee — SQL Expansion Analysis

## Business Problem
Monday Coffee, an Indian coffee brand, has been selling online since January 2023 and has seen strong demand in several cities. As part of its next growth phase, the company wants to open its first three physical coffee shops. This project analyzes sales, customer, and city-level data to recommend the top three cities for expansion.

## Tools Used
- MySQL / MySQL Workbench
- SQL: JOINs, aggregate functions, GROUP BY, filtering, calculated fields

## Dataset
- **city** — 14 Indian cities with population, estimated rent, and city rank
- **products** — 29 coffee-related products with pricing
- **customers** — ~497 customers, linked to their city
- **sales** — ~10,000+ individual sales transactions, including rating and revenue

## Business Questions Answered
1. City market size by population
2. Affordable cities for expansion (by estimated rent)
3. Total orders placed
4. Overall revenue
5. Best-rated orders
6. Cheapest and priciest products
7. Revenue per product
8. Customers with their city names
9. Revenue by city
10. Estimated coffee consumers per city (25% of population)
11. Unique customers per city
12. Customer satisfaction by city (average rating)

## Key Insight & Recommendation
Based on this analysis, **Bangalore, Chennai, and Pune** emerge as the strongest candidates for the company's next three coffee shop locations. These three cities lead not only in total revenue generated, but also in customer satisfaction, with average ratings around 4.5 — noticeably higher than the 3.4-3.5 range seen elsewhere. This suggests an already engaged, happy customer base that a physical store could convert into stronger loyalty and repeat visits.

While Delhi and Mumbai have larger overall populations (and therefore bigger theoretical markets), their comparatively lower satisfaction scores (~3.4-3.5) suggest more caution is warranted before prioritizing them for expansion — the brand hasn't yet built the same level of customer goodwill there.

## Sample Query
```sql
-- Revenue by City
SELECT 
    ci.city_name,
    SUM(s.total) AS total_revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN city ci ON c.city_id = ci.city_id
GROUP BY ci.city_name;
```

## Files in This Repository
- `schema.sql` — database structure
- `analysis_queries.sql` — all 12 business questions with SQL solutions
- `data/` — source CSV files
