# NovaMart-SQL-PowerBI-Sales-and-Customer-Analytics
NovaMart is an end-to-end subscription and customer analytics project for a digital-first Nigerian lifestyle subscription company offering curated wellness, essentials, snacks, and tech bundles. Restored in PostgreSQL and modeled in Power BI, the solution turns raw order, payment, customer, and support ticket data into clear performance metrics, interactive dashboards, and actionable retention and product recommendations.

> **This is both an SQL analysis project and a Power BI reporting project.** The original SQL script and editable Power BI report are included below.
> 
## Overview
NovaMart operates 100% online across major Nigerian cities, delivering personalized subscription bundles and one-time orders while tracking customer loyalty and support interactions digitally. Despite rapid growth, leadership lacked standardized KPIs, clean payment filtering, and unified reporting across product performance, customer loyalty tiers, and support ticket ratings. This project establishes a PostgreSQL analytical baseline and an interactive Power BI reporting suite with dynamic metric switching (Revenue vs. Units Sold).

## Problem Statement and Project Objectives
### Problem Statement
NovaMart scaled quickly without centralized visibility into which bundles drive profit, whether discounts help or hurt, which loyalty tiers generate long-term value, or what drives lower customer support ratings. Fragmented reporting—compounded by mixed recurring and one-time orders, unfiltered failed or pending payments, and incomplete June 2025 data—made it difficult for leadership to make confident decisions around product mix, retention, and service operations.

### Project Objectives
- Bundle & Category Performance: Identify top-performing and underperforming bundles across categories (Wellness, Essentials, Snacks, Tech) and sizes (Small, Medium, Large) by both revenue and units sold.
- Payment & Revenue Integrity: Separate successful payments from failed or pending transactions so revenue and spend metrics reflect verified cash collection.
- Loyalty & Geographic Segmentation: Evaluate spending and subscription volume across loyalty tiers (Silver, Gold, Platinum) and major Nigerian cities (Port Harcourt, Enugu, Lagos, Ibadan, Kano, Abuja).
- Support Feedback & Resolution Tracking: Connect customer support issue types and resolution statuses (Escalated, Resolved, Pending) to ticket ratings to pinpoint friction points.
- SQL Exploration & Executive Reporting: Answer core business questions in PostgreSQL and deliver an interactive Power BI dashboard for weekly and monthly monitoring.

## Data Model and Relationships
<img width="932" height="470" alt="Data Model" src="https://github.com/user-attachments/assets/14bc7fd2-8fe2-4e7d-ae36-2f7b14f004ac" />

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

