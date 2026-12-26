# E-commerce Sales Funnel & Revenue Analysis

**Tools:** SQL | Google BigQuery | Excel

## 1. Project Overview

This project focuses on analysing customer shopping behaviour on an e-commerce website to understand how visitors move from browsing products to completing purchases.

Using SQL and Google BigQuery, I analysed customer activities, identified major drop-off points, compared marketing channel performance, measured the time taken to complete purchases and evaluated overall revenue.

The main objective was to understand why visitors browse products without adding them to their shopping carts and identify opportunities to improve sales and customer conversion.

## 2. Business Problem

The e-commerce business attracts visitors through different marketing channels, but a significant number of visitors leave without purchasing.

The business wants to understand:

- How many visitors progress through each stage of the shopping journey?
- At which stage does the business lose the most potential customers?
- Why are visitors browsing products without adding them to their carts?
- Which marketing channels generate more purchases?
- How long does it take customers to complete a purchase?
- What improvements can increase sales and revenue?

## 3. Project Objectives

- Analyse the five stages of the e-commerce sales funnel.
- Calculate conversion rates between different stages.
- Identify major customer drop-off points.
- Compare marketing channel performance.
- Analyse the time taken by customers to complete purchases.
- Calculate revenue, total orders and average order value.
- Develop practical recommendations to improve customer conversion and sales.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| SQL | Data analysis and calculations |
| Google BigQuery | Running SQL queries |
| Excel | Initial dataset inspection |
| CSV | Raw dataset |

## 5. Dataset Overview

**Dataset Name:** Project1_user_events

The dataset contains customer activities recorded on an e-commerce website.

| Dataset Information | Details |
|---|---:|
| Total Records | 9,381 |
| Unique Users | 5,000 |
| Event Types | 5 |
| Traffic Sources | 4 |
| Products | 6 |
| Date Range | 30 December 2025 – 3 February 2026 |

### Dataset Columns

| Column | Description |
|---|---|
| event_id | Unique identifier for each activity |
| user_id | Unique customer identifier |
| event_type | Type of customer activity |
| event_date | Date and time of activity |
| product_id | Product identifier |
| amount | Purchase amount |
| traffic_source | Source through which the customer visited the website |

### Customer Activities

| Event Type | Description |
|---|---|
| page_view | Customer visits a website page |
| add_to_cart | Customer adds a product to the cart |
| checkout_start | Customer starts the checkout process |
| payment_info | Customer provides payment information |
| purchase | Customer completes a purchase |

## 6. Project Workflow

The project was divided into six major analytical steps.

```mermaid
flowchart TD
    A["Raw E-commerce Dataset"] --> B["Data Exploration"]
    B --> C["Sales Funnel Analysis"]
    C --> D["Conversion Rate Analysis"]
    D --> E["Marketing Channel Analysis"]
    E --> F["Time to Conversion Analysis"]
    F --> G["Revenue Analysis"]
    G --> H["Business Insights"]
    H --> I["Business Recommendations"]
```

## 7. Analysis and Key Findings

### 7.1 Sales Funnel Analysis

Created a five-stage sales funnel to understand how customers progress through the shopping journey.

**Customer Journey**

```mermaid
flowchart TD
    A["Page View<br/>4,291 Users"] --> B["Add to Cart<br/>1,338 Users"]
    B --> C["Checkout Start<br/>954 Users"]
    C --> D["Payment Information<br/>770 Users"]
    D --> E["Purchase<br/>709 Users"]
```

**Funnel Results**

| Funnel Stage | Customers |
|---|---:|
| Page View | 4,291 |
| Add to Cart | 1,338 |
| Checkout Start | 954 |
| Payment Information | 770 |
| Purchase | 709 |

**Conversion Rate Analysis**

```mermaid
xychart-beta
    title "Customers at Each Funnel Stage"
    x-axis ["Page View", "Add to Cart", "Checkout", "Payment", "Purchase"]
    y-axis "Customers" 0 --> 4500
    bar [4291, 1338, 954, 770, 709]
```

| Conversion Stage | Conversion Rate |
|---|---:|
| View to Add to Cart | 31.2% |
| Add to Cart to Checkout | 71.3% |
| Checkout to Payment | 80.7% |
| Payment to Purchase | 92.1% |

**Key Findings**

- Only 31.2% of website visitors added products to their carts.
- Approximately 68.8% of visitors left without adding anything to their carts.
- 71.3% of cart users proceeded to checkout.
- 92.1% of users who provided payment information completed their purchases.

**Business Insight:**

The biggest customer drop-off occurs between Page View and Add to Cart. The business is attracting visitors, but many are not interested enough to proceed with a purchase.

This indicates a potential window-shopping problem that needs further investigation.

### 7.2 Marketing Channel Analysis

Compared four marketing channels to understand which sources bring visitors who are more likely to purchase.

**Channel Performance**

| Traffic Source | Visitors | Purchases | Conversion Rate |
|---|---:|---:|---:|
| Email | 449 | 152 | 33.9% |
| Organic | 1,757 | 300 | 17.1% |
| Paid Ads | 824 | 173 | 21.0% |
| Social | 1,261 | 84 | 6.7% |

**Marketing Channel Comparison**

```mermaid
xychart-beta
    title "Purchase Conversion by Marketing Channel"
    x-axis ["Email", "Organic", "Paid Ads", "Social"]
    y-axis "Conversion Rate (%)" 0 --> 40
    bar [33.9, 17.1, 21.0, 6.7]
```

**Key Findings**

- Email generated the highest purchase conversion rate at 33.9%.
- Organic traffic generated the highest number of purchases (300).
- Paid Ads achieved a 21% conversion rate.
- Social Media generated 1,261 visitors but only 84 purchases.
- Social Media had the lowest purchase conversion rate at 6.7%.

**Business Insight:**

Email performs better in converting visitors into customers, while Social Media attracts visitors but generates comparatively fewer purchases.

### 7.3 Time to Conversion Analysis

Analysed how much time customers take to complete their shopping journey.

**Customer Journey Time**

```mermaid
flowchart LR
    A["Page View"] -->|"11.21 Minutes"| B["Add to Cart"]
    B -->|"13.35 Minutes"| C["Purchase"]
```

| Customer Journey | Average Time |
|---|---:|
| View to Add to Cart | 11.21 Minutes |
| Add to Cart to Purchase | 13.35 Minutes |
| Total Purchase Journey | 24.56 Minutes |

**Key Findings**

- Customers take approximately 11 minutes to add products to their carts.
- The average time from adding a product to completing a purchase is approximately 13 minutes.
- The overall purchase journey takes approximately 25 minutes.

**Business Insight:**

Understanding the time customers spend at each stage can help the business identify opportunities to make product discovery and purchasing easier.

### 7.4 Revenue Analysis

Evaluated the financial performance of the e-commerce business using purchase records.

**Revenue Performance**

| Revenue Metric | Result |
|---|---:|
| Total Visitors | 4,291 |
| Total Buyers | 709 |
| Total Orders | 709 |
| Total Revenue | $76,191.82 |
| Average Order Value | $107.46 |
| Revenue per Buyer | $107.46 |
| Revenue per Visitor | $17.76 |

**Revenue Overview**

```mermaid
flowchart TD
    A["4,291 Website Visitors"] --> B["709 Buyers"]
    B --> C["709 Orders"]
    C --> D["$76,191.82 Total Revenue"]
    D --> E["$107.46 Average Order Value"]
```

**Key Findings**

- The business generated $76,191.82 in total revenue.
- A total of 709 customers completed purchases.
- The average order value was $107.46.
- Revenue per visitor was $17.76.

**Business Insight:**

Improving the number of visitors who add products to their carts could create an opportunity to increase sales without relying entirely on additional website traffic.

## 8. Overall Business Insights

| Business Area | Key Finding |
|---|---|
| Customer Behaviour | 68.8% of visitors did not add products to their carts |
| Sales Funnel | View-to-Cart is the biggest drop-off stage |
| Email Marketing | Highest purchase conversion at 33.9% |
| Social Media | Lowest purchase conversion at 6.7% |
| Checkout | 92.1% payment-to-purchase conversion |
| Revenue | $76,191.82 total revenue |
| Average Order Value | $107.46 |

### Major Business Problem: The Window-Shopping Effect

The analysis revealed that a large number of visitors browse products without adding anything to their shopping carts.

Possible reasons to investigate:

- Product prices may not be competitive.
- Product descriptions or images may not be attractive enough.
- Customers may not find relevant products.
- Customer reviews and ratings may be insufficient.
- Social media campaigns may be attracting visitors with low purchase interest.

These are possible explanations and require further investigation.

## 9. Business Recommendations

### 9.1 Website and Product Page Improvements

- Improve product images and descriptions.
- Display customer reviews and ratings.
- Make product prices and delivery charges clear.
- Improve the visibility of Add to Cart buttons.
- Make product discovery easier.

### 9.2 Marketing Improvements

- Review social media campaigns that generate traffic but fewer purchases.
- Focus on attracting visitors who are more likely to buy.
- Strengthen email marketing campaigns.
- Introduce targeted campaigns for visitors who previously viewed products.

### 9.3 Financial Improvements

- Monitor advertising costs against average order value.
- Compare the performance of different marketing channels.
- Track revenue per visitor.
- Evaluate marketing profitability using actual advertising cost data.

### 9.4 Customer Experience Improvements

- Make website navigation easier.
- Display clear return and refund policies.
- Improve product information.
- Investigate customer concerns before checkout.

## 10. SQL Concepts Used

The following SQL concepts were used throughout the project:

- SELECT and DISTINCT
- WHERE and GROUP BY
- COUNT and COUNT DISTINCT
- SUM and AVG
- CASE WHEN statements
- Common Table Expressions (CTEs)
- MIN and MAX
- ROUND
- DATE_SUB
- TIMESTAMP_DIFF
- Conditional Aggregation

## 11. Project Limitations

- The dataset identifies customer activities but does not explain the exact reasons behind customer decisions.
- Advertising costs are unavailable, so actual marketing profitability cannot be calculated.
- Product-level performance requires additional analysis.
- Funnel calculations count unique users at each stage and do not fully validate the chronological order of every customer's events.
- Further customer research and A/B testing are required to confirm the reasons behind low Add-to-Cart conversion.

## 12. Future Scope

- Product-level sales and performance analysis.
- Customer segmentation based on shopping behaviour.
- A/B testing of product pages.
- Customer retention and repeat purchase analysis.
- Marketing expenditure and return analysis.
- Interactive Power BI or Tableau dashboard.
- Predictive analysis of customer purchase behaviour.

## 13. Conclusion

This project demonstrates how SQL and Google BigQuery can be used to understand e-commerce customer behaviour and identify business improvement opportunities.

The analysis revealed that 68.8% of website visitors leave without adding products to their shopping carts, making it the biggest challenge in the sales funnel.

It also highlighted the strong performance of Email Marketing compared with Social Media.

The findings provide practical recommendations to improve product pages, attract more relevant visitors, strengthen marketing performance and increase sales.

## 14. Project Structure

```text
Ecommerce-Sales-Funnel-Analysis/
│
├── Dataset/
│   └── user_events.csv
│
├── SQL/
│   └── Ecommerce_Sales_Funnel_Analysis.sql
│
├── Visualizations/
│   └── Dashboard_Screenshots/
│
└── README.md
```

## 15. Author

**Souhardya Sarkar**

LinkedIn: https://www.linkedin.com/in/souhardya-sarkar/

GitHub: https://github.com/Souhardya-Sarkar1999

**Project Category:** E-commerce Analytics | Sales Funnel Analysis | Revenue Analysis

**Technology:** SQL | Google BigQuery
