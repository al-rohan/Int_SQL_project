# SQL Project: E-Commerce Sales Analysis

## 📑 Introduction
This project analyzes customer behavior, retention, and lifetime value for an e-commerce platform using PostgreSQL. The goal is to uncover clear transactional trends that help the company improve customer retention and maximize revenue growth.

---

## 🎯 Business Questions
The analysis is structured around answering three high-impact business questions:
1. **Customer Segmentation:** Who are our top-spending customers, and how much of our total revenue comes from them?
2. **Cohort Analysis:** How do different groups of customers behave over time based on when they made their first purchase?
3. **Retention & Churn:** How many customers come back for a second purchase, and when do we lose them?

---  

## 🛠️ Data Clean Up & Preparation
* **Created unified view:** Combined transactions and customer details into a single reference table.
* **Aggregated revenue metrics:** Consolidated sales and customer data to track total spend accurately.
* **Calculated cohort baselines:** Isolated the exact first purchase dates for every customer.

---  

## 📊 Analysis & Insights

### 1. Customer Segmentation

**🖥️ Query:** [1_customer_segmentation.sql](project\1_customer_segmentation.sql)

* Categorized the customer base into High, Medium, and Low-value tiers based on total lifetime value (LTV).
* Aggregated overall revenue contributions and user counts for each distinct segment.
* Evaluated percentage shares to determine revenue concentration.

**📈 Visualization:**

![Customer Segmentation](assets\1_customer_segmentation.png)

📊 **Key Findings:**
* **High Value:** Just 12,372 customers drive a massive **65.6%** of total revenue ($135.4M).
* **Medium Value:** A broad middle tier of 24,743 customers contributes **32.3%** of revenue ($66.6M).
* **Low Value:** The remaining 12,372 customers account for only **2.1%** of total spend ($4.3M).

💡 **Business Insights:**
* **VIP Loyalty Retention:** Because the High-Value segment dominates over mid and low tiers combined, maintaining their loyalty is critical. A premium retention or reward program should be built specifically for these 12,372 VIPs to protect the highest revenue stream.
* **Nudge the Middle:** The Medium-Value segment represents the largest pool of buyers by headcount. Creating personalized upgrade paths or bundle deals could transition them into high-value shoppers, tapping into a significant growth opportunity.
* **Low-Value Automation:** The Low-Value segment yields minimal returns despite representing equal headcount to the top tier. Broad marketing spend here should be limited to automated, low-cost re-engagement campaigns focusing on increasing their purchase frequency.

---  

### 2. Cohort Performance Analysis

**🖥️ Query:** [2_cohort_analysis.sql](project\2_cohort_revenue_analysis.sql)

* Grouped customers into historical cohorts based on the year of their first purchase (2015–2024).
* Tracked the scale of acquisition by calculating total unique customers acquired each year.
* Analyzed overall cohort spending trends by measuring average customer revenue across time.

**📈 Visualization:**

![Cohort Performance](assets\2_cohort_analysis.png)

📊 **Key Findings:**
* **Acquisition Peak & Crash:** Customer acquisition peaked sharply in 2022 with **9,010** new customers, but experienced a drastic decline through 2023 down to a low of **1,402** in 2024.
* **Declining Individual Value:** Average revenue per customer is on a downward trend. Older cohorts consistently spent more (peaking at $2,896 in 2016), whereas the newest 2024 cohort dropped to an average of **$1,972**.
* **The 2020 Anomaly:** A significant drop in acquisition occurred in 2020 (falling to 3,031 customers), accompanied by a parallel dip in average individual customer revenue ($2,329).

💡 **Business Insights:**
* **Post-Peak Retention Focus:** The massive influx of new customers acquired in 2022 represents a huge revenue opportunity. Targeted re-engagement campaigns should prioritize keeping these users active before they permanently lapse.
* **Diagnose the Value Drop:** Newer cohorts are spending nearly $1,000 less per customer on average than historical ones. The company needs to investigate if this is due to shifting product quality, lack of effective onboarding, or aggressive competitor pricing.
* **Stabilize Acquisition Funnels:** The extreme volatility in customer acquisition numbers—especially the steep drop-off after 2022—suggests unstable marketing strategies. Funnels must be optimized to ensure consistent, sustainable yearly growth rather than unpredictable spikes.

---  

### 3. Customer Retention & Churn Analysis

**🖥️ Query:** [3_retention_analysis.sql](project\3_customer_retention.sql)

* Analyzed historical customer cohorts to track the long-term ratio of active versus churned users.
* Calculated exact volume and percentage metrics for churned segments within each registration year.
* Evaluated baseline stability to determine whether retention issues are systemic or cohort-specific.

**📈 Visualization:**

![Customer Retention and Churn](assets\3_customer_retention.png)

📊 **Key Findings:**
* **Systemic Retention Deficit:** Churn rates are critically high and flat across all historical groups, consistently hovering between **90% and 92%** regardless of the cohort year.
* **Low Active Core:** Across nearly a decade of customer acquisition, only a tiny fraction (**8% to 10%**) of any given cohort remains active on the platform.
* **Volume Risk Exposure:** The high-volume acquisition years face severe losses. For example, out of 9,010 customers acquired in 2022, a massive **8,073 users** have completely churned from the platform.

💡 **Business Insights:**
* **Re-engineer Onboarding Loops:** Because the churn rate remains virtually identical across early and recent cohorts, the platform suffers from a systemic retention issue. The primary focus must shift toward optimizing the initial post-purchase experience to keep new buyers engaged past their first transaction.
* **Launch Early Win-Back Actions:** Rather than trying to save long-lost accounts, marketing spend should deploy automated triggers to target users within 30 to 60 days of their initial purchase, as this window represents the most critical drop-off phase.
* **Prioritize Retention over Acquisition:** Scaling up expensive ad campaigns to acquire new users is highly inefficient when 90% of those acquired consistently leave. Shifting a portion of the marketing budget away from acquisition and toward loyalty infrastructure will yield a much higher return on investment (ROI).

---  

## 🚀 Strategic Recommendations

Based on the data analysis and visualization findings, the company should immediately execute the following three targeted strategies to maximize revenue and stop customer leakage:

1. **Protect the High-Value Core (Segmentation Strategy)**
   * **Action:** Launch an exclusive VIP Loyalty Program tailored specifically for the 12,372 High-Value customers who generate **65.6%** of total revenue. 
   * **Objective:** Ensure these critical users remain active, as losing a single VIP shopper heavily impacts the company's bottom line compared to mid or low-tier users.

2. **Re-engineer the Post-Purchase Onboarding (Retention Strategy)**
   * **Action:** Shift a portion of the marketing budget away from expensive customer acquisition campaigns and invest it into automated post-purchase email and sms flows.
   * **Objective:** Address the systemic **90%+ churn rate** by engaging shoppers within the first 30–60 days after their initial transaction to secure a second order.

3. **Diagnose and Fix the Value Decline (Cohort Strategy)**
   * **Action:** Conduct an internal review of pricing structures, product quality, and competitor positioning for the years 2023 and 2024.
   * **Objective:** Reverse the downward trend where average customer revenue dropped by nearly **$1,000** per customer compared to older, historical cohorts.

---  

## ⚙️ Technical Details

* **Database:** PostgreSQL
* **Analysis Tools:** PostgreSQL, DBeaver
* **Visualization Tool:** Gemini

---
