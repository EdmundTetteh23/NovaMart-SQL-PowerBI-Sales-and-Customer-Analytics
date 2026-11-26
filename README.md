# NovaMart-SQL-PowerBI-Sales-and-Customer-Analytics
NovaMart is a subscription and customer analytics project for a digital-first Nigerian lifestyle subscription company offering curated wellness, essentials, snacks, and tech bundles.

> **This is both an SQL analysis project and a Power BI reporting project.** The original SQL script and editable Power BI report are included below.

## Table of Contents
- [Overview](#overview)
- [Problem Statement and Project Objectives](#Problem-Statement-and-Project-Objectives)
- [SQL Analysis](#SQL-Analysis)
- [Data Model and Relationships](#Data-Model-and-Relationships)
- [Dashboards and Visualizations](#Dashboards-and-Visualizations)
- [Key Business Insights](#Key-Business-Insights)
- [Strategic Recommendations](#Strategic-Recommendations)
- [Tech Stack](#Tech-Stack)

## Overview
NovaMart is a Nigerian e-commerce business operating across major Nigerian cities offering curated personalized subscription bundles through monthly subscriptions and one-time purchases. This project uses PostgreSQL and Power BI to analyze sales, bundle performance, customer loyalty, payment trends and support feedback. The goal is to uncover actionable insights that can help improve product performance, customer retention and business decision-making.

## Problem Statement and Project Objectives
### Problem Statement
NovaMart scaled quickly without centralized visibility into which bundles drive profit, whether discounts help or hurt, which loyalty tiers generate long-term value, or what drives lower customer support ratings. Fragmented reporting—compounded by mixed recurring and one-time orders, unfiltered failed or pending payments, and incomplete June 2025 data—made it difficult for leadership to make confident decisions around product mix, retention, and service operations.

### Project Objectives
- Bundle & Category Performance: Identify top-performing and underperforming bundles across categories (Wellness, Essentials, Snacks, Tech) and sizes (Small, Medium, Large) by both revenue and units sold.
- Payment & Revenue Integrity: Separate successful payments from failed or pending transactions so revenue and spend metrics reflect verified cash collection.
- Loyalty & Geographic Segmentation: Evaluate spending and subscription volume across loyalty tiers (Silver, Gold, Platinum) and major Nigerian cities (Port Harcourt, Enugu, Lagos, Ibadan, Kano, Abuja).
- Support Feedback & Resolution Tracking: Connect customer support issue types and resolution statuses (Escalated, Resolved, Pending) to ticket ratings to pinpoint friction points.
- SQL Exploration & Executive Reporting: Answer core business questions in PostgreSQL and deliver an interactive Power BI dashboard for weekly and monthly monitoring.

## SQL Analysis
All five core business questions from the case study brief were queried and verified in PostgreSQL:

- Top 3 bundles by subscription volume/count
<img width="1050" height="641" alt="1" src="https://github.com/user-attachments/assets/72c01083-7eb9-4c69-9ad2-74a48545db7d" />

- Average spend per loyalty tier
<img width="1047" height="640" alt="2" src="https://github.com/user-attachments/assets/cb7db058-b15b-4625-9348-5461e2fd3e2e" />

- Failed payments count by payment methods
<img width="1051" height="640" alt="3" src="https://github.com/user-attachments/assets/1bfa952f-6d4e-4c4a-b8ab-d3a1832fb48b" />

- Total revenue by bundle category
<img width="1051" height="641" alt="4" src="https://github.com/user-attachments/assets/50ed58a0-ca16-4e89-850c-50b83175e349" />

- Issue types with the lowest ratings
<img width="1051" height="640" alt="5" src="https://github.com/user-attachments/assets/09f6070a-c6d6-470c-b846-316682b9fe1b" />

## Data Model and Relationships
- subscriptions: Stores central transactional metrics (subscription_id, order_date, quantity, unit_price, discount, total_value, Revenue, Units Sold) linked via keys (subscription_id, customer_id, bundle_id).
- payments: Captures payment transaction details and outcomes (payment_id, subscription_id, payment_date, payment_method, payment_status, is_successful).
- bundles: Details subscription bundle attributes and availability (bundle_id, bundle_name, category, bundle_size, unit_price, is_active).
- customers: Tracks customer profile and loyalty attributes (customer_id, first_name, last_name, email, gender, birth_year, city, loyalty_tier).
- support_tickets: Logs customer support issues, ratings, and resolution states (ticket_id, customer_id, submission_date, issue_type, rating, resolution_status).
<img width="932" height="470" alt="Data Model" src="https://github.com/user-attachments/assets/14bc7fd2-8fe2-4e7d-ae36-2f7b14f004ac" />

## Dashboards and Visualizations
### Dashboard 1
Revenue: Highlights executive KPIs (₦189.81M revenue, 12.5K orders, 17K units, 1.2K customers), category and size splits led by Wellness (₦73M) and Large bundles (₦67.0M), monthly revenue movement (dipping in June, peaking at ₦17.4M in October), and ticket ratings by resolution status
<img width="599" height="449" alt="Page 1 - Revenue" src="https://github.com/user-attachments/assets/4159ee8f-ef1e-4ba0-b9c5-72632ae1ecd9" />

Units: Mirrors the core KPIs and support ratings while shifting to unit volume, led by Wellness (6.8K units) and Large bundles (6.1K units), with monthly volume bottoming out in June (1,085) and hitting 1,593 in October.
<img width="598" height="447" alt="Page 1 - Units" src="https://github.com/user-attachments/assets/29350f3f-d75d-47ef-949e-fcd600482cbf" />

### Dashboard 2
Geographic & Loyalty Tier Analysis: Deep dive into regional and customer segment performance showing top cities by units sold (Port Harcourt, Enugu, Lagos, Ibadan, Kano), revenue share by loyalty tier (Silver at 59%, Gold at 31%, Platinum at 10%), and a city-by-tier distribution treemap across major Nigerian cities.
<img width="599" height="447" alt="Page 2" src="https://github.com/user-attachments/assets/f38cfdf8-3d3a-4759-848d-fb61af69ea3f" />

## Key Business Insights
- Wellness & Essentials Anchor Demand: Wellness (₦73M, 6.8K units) and Essentials (₦59M, 5.4K units) account for the vast majority of NovaMart's revenue and unit volume, while Tech (₦14M, 1.2K units) represents a much smaller niche.
- Balanced Bundle Sizing Across Tiers: Revenue and units are distributed fairly evenly across Large (35%), Small (33%), and Medium (31–32%) bundles, showing customers buy across sizes rather than relying on a single format.
- Silver Drives Volume Revenue, Platinum Is High-Value: Silver members generate ₦112.0M (59% of loyalty revenue) with high counts across every major city, while Platinum contributes ₦18.1M (10%) from a smaller member base.
- Broad Multi-City Footprint & Q4 Momentum: Demand is well distributed across Port Harcourt, Enugu, Lagos, Ibadan, and Kano, with revenue and unit sales rebounding strongly after June to peak in October (₦17.4M / 1,593 units).
Support Ratings Hover Around 3.6–3.7: Average ratings sit between 3.6 and 3.7 across Escalated, Resolved, and Pending tickets, signaling room to improve post-resolution satisfaction.

## Strategic Recommendations
- Expand High-Performing Wellness & Essentials Offers: Focus on Wellness and Essentials bundles, as these are performing well. Encourage repeat purchases through refill offers and relevant cross-selling opportunities, while reviewing the pricing and positioning of Tech bundles to understand how to improve customer uptake.
- Build a Clear Upgrade Path from Silver to Platinum: Introduce structured perks, early access, or bundle incentives that move high-engagement Silver subscribers up into Gold and Platinum tiers.
- Align Campaigns & Stocking with Q3–Q4 Peaks: Increase inventory readiness and retention campaigns ahead of the August–October ramp-up, while accounting for partial-period reporting in June.
- Address Failed Payments & Ticket Friction: Audit payment failure reasons by payment method to recover lost renewals, and review lowest-rated ticket issue types and Pending/Resolved workflows to lift ratings above 3.7.

## Tech Stack
Database & SQL: PostgreSQL (SELECT, WHERE, GROUP BY, JOIN, aggregations, filtering on payment status and active bundles)
Data Modeling and Data Visualization: Microsoft Power BI Desktop
