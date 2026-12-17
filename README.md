# Uber Ride Operations & Customer Analytics

### SQL | Power BI | DAX | Power Query

## Project Overview

This project focuses on analyzing 150,000 Uber ride bookings to understand ride performance, customer and driver cancellations, vehicle demand, payment behavior, and operational efficiency.

The objective is to identify operational challenges, understand booking patterns, and generate actionable business insights to improve ride completion and customer experience.

## Business Problems

- What is the overall booking and ride completion performance?
- What are the major reasons for customer and driver cancellations?
- Which vehicle type has the highest booking demand?
- Which pickup locations generate the highest booking volume?
- What are the major reasons for incomplete rides?
- Which payment methods contribute the highest booking value?
- How do ride distance and ratings vary across vehicle types?
- What are the busiest booking periods?

## Dataset Overview

- Total Records: 150,000
- Total Columns: 21
- Data Source: Kaggle – Uber Ride Analytics Dataset

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data analysis and SQL queries |
| Power BI | Interactive dashboard development |
| Power Query | Data cleaning and transformation |
| DAX | KPI calculations and measures |
| Excel | Initial data exploration |

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Bookings | 150K |
| Completed Rides | 93K |
| Completion Rate | 62% |
| Driver Cancellations | 27K |
| Customer Cancellations | 10.5K |
| Incomplete Rides | 9K |
| No Driver Found | 10.5K |

## Dashboard Preview

### Executive Overview

![Executive Overview](Executive_Overview.png)

### Ride Demand & Operational Analysis

![Ride Demand and Payment Analysis](Ride_Demand_and_Payment_Analysis.png)

### Business Insights & Recommendations

![Business Insights and Recommendations](Business_Insights_and_Recommendations.png)

## Key Business Insights

- 62% of total bookings were successfully completed.
- Driver cancellations accounted for 18% of total bookings.
- Customer cancellations accounted for 7% of total bookings.
- Auto recorded the highest booking demand.
- Wrong Address was the most common customer cancellation reason.
- No Driver Found accounted for 7% of total bookings.

## Business Recommendations

- Reduce driver cancellations by investigating major cancellation reasons.
- Improve driver availability in high-demand locations.
- Address common customer cancellation reasons.
- Optimize vehicle availability based on booking demand.
- Investigate incomplete rides and their reasons.
- Monitor booking value and payment trends.

## SQL Analysis

SQL concepts used in this project:

- Aggregate Functions
- GROUP BY and ORDER BY
- Common Table Expressions (CTEs)
- Subqueries
- Window Functions
- RANK and DENSE_RANK
- LAG
- Date and Time Analysis

## Project Structure

```text
Uber-Ride-Operations-Customer-Analytics/
│
├── uber_data.csv
├── uber_analysis.sql
├── Uber_Dashboard.pbix
├── Executive_Overview.png
├── Ride_Demand_and_Payment_Analysis.png
├── Business_Insights_and_Recommendations.png
├── LICENSE
└── README.md
```

## Conclusion

This project demonstrates how SQL and Power BI can be used to analyze ride-hailing operations, identify booking and cancellation patterns, evaluate vehicle demand, and communicate business insights through interactive dashboards.

## Author

**Bharath Yadav Pogaku**

Aspiring Data Analyst
