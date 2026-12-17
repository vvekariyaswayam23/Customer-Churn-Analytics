# Customer Churn Analytics

**Business Analytics Project | MySQL Workbench · Power BI**

A customer churn analysis project focused on understanding subscription behavior, customer engagement, and retention opportunities.

The analysis uses a sample of **1,000 customers** from the original 100,000-record dataset. SQL queries help explore churn patterns, while an interactive Power BI dashboard presents the results in a single-page view.

---

## Project Objectives

- Measure customer churn and retention.
- Compare churn rates across subscription plans and age groups.
- Examine customer engagement through total sessions and feedback scores.
- Identify customer segments that could benefit from retention initiatives.

---

## Tools & Technologies

| Tool | Purpose |
| :--- | :--- |
| MySQL Workbench | Data import, validation, SQL queries and business analysis |
| Power Query | Data cleaning, transformation and calculated columns |
| Power BI Desktop | Data modeling, DAX measures and interactive dashboard |
| Microsoft PowerPoint | Project findings and recommendations |

---

## Dataset Overview

The working dataset contains **1,000 customer records** and **10 original fields**, including customer demographics, subscription type and dates, last login date, total sessions, feedback score and churn status.

`IsChurned = 1` indicates a churned customer, while `IsChurned = 0` indicates an active customer.

The sample preserves the overall churn proportion approximately. All reported results below refer to this sample.

---

## Dashboard Preview

<img width="1440" height="810" alt="Dashboard" src="https://github.com/user-attachments/assets/ee2615e3-8382-4a15-a31b-41bc0cf220d8" />


The dashboard includes four KPI cards, four analytical visuals and three interactive slicers for Subscription Type, Gender and Age Group.

The trend chart uses SubscriptionDate to compare subscription cohorts. The screenshot shows the year-level drill view.

---

## Key Performance Indicators

| KPI | Result |
| :--- | ---: |
| Total Customers | 1,000 |
| Churned Customers | 422 |
| Active Customers | 578 |
| Churn Rate | 42.20% |
| Retention Rate | 57.80% |
| Average Feedback Score | 5.81 |
| Average Days Since Last Login | 47 |

*The average days since last login reflects the dashboard snapshot on 17 December 2026 and may change after refreshing the report.*

---

## Key Findings

- **Subscription type:** Monthly subscriptions recorded the highest churn rate at **52.40%**, compared with 34.59% for quarterly and 28.37% for yearly subscriptions.

- **Age group:** Customers under 25 had the highest churn rate among age groups, at **46.11%**.

- **Engagement:** Churned customers averaged **46.06 sessions**, compared with 63.21 sessions for active customers.

- **Feedback:** The average feedback score was 5.31 among churned customers and 6.17 among active customers.

These findings describe associations in the sample rather than proving causal relationships.

---

## Business Recommendations

- Test incentives that encourage monthly subscribers to consider longer-term plans.

- Improve onboarding and engagement for younger customer segments.

- Monitor declining customer activity and introduce timely re-engagement reminders.

- Follow up on low feedback scores to identify and resolve recurring customer concerns.

---

## Repository Files

| File | Description |
| :--- | :--- |
| `CustomerSubscriptions_1000.csv` | Customer sample used for dashboard analysis |
| `ChurnAnalysis.sql` | Database setup, validation and business analysis queries |
| `ChurnDashboard.pbix` | Interactive Power BI dashboard |
| `ChurnSummary.txt` | Business insights and recommendations |
| `Customer_Churn_Report.pptx` | Project presentation and findings |
| `Dashboard.png` | Dashboard screenshot |

---

## How to Explore the Project

1. Import the customer CSV into MySQL and run the analysis queries.
2. Open `ChurnDashboard.pbix` in Power BI Desktop. If prompted, update the CSV source path.
3. Use the slicers to explore customer segments and compare churn patterns.
4. Review the project summary and presentation for the findings and recommendations.

---

## Conclusion

The project demonstrates an end-to-end business analytics workflow, from SQL-based data preparation and analysis to an interactive Power BI dashboard and a concise business report.

The analysis highlights subscription type, customer engagement and feedback as useful areas to investigate when planning retention initiatives.
