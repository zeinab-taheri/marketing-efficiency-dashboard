# Marketing Efficiency Dashboard

![Dashboard](images/Screenshot%202026-12-01%20at%2022.22.28.png)

Which advertising platforms pay for themselves? A 2022 vs 2023 comparison of ad spend, orders and revenue for an online retailer.

## Source note
This is my own work, based on a team project from the iO-Sphere Skills Bootcamp (Data Analytics). The company (Prism) and all of its data are fictional. No course branding or copied material is included.

## Problem
The marketing lead asked: "Which channels and platforms pay for themselves?" The team needed a small set of key performance indicators (KPIs) that would answer this for 2023 and compare it with 2022.

## My role
I was the definitions lead in a team of three. I defined how each KPI is calculated, wrote the SQL in BigQuery, and checked every KPI two ways (Excel and SQL) so the dashboard numbers could be trusted.

## Approach
Five KPIs:
- Return on ad spend (ROAS) = revenue ÷ ad spend
- Cost per order = ad spend ÷ number of orders
- Ad spend by platform (Google, Meta, RTB House)
- Click-through rate (CTR) by platform = clicks ÷ impressions
- Overall CTR, all platforms combined

Key decisions:
- Revenue and orders (file 02) and spend (file 01) come from separate fact tables. They are never joined together: each is queried on its own and the results are divided.
- Orders are counted as distinct transaction IDs, because one order can have several item rows.
- Rates are calculated from totals (total clicks ÷ total impressions), not by averaging daily rates.
- ROAS is blended across all platforms, because sales are not linked to a platform.
- Every table is joined to the date table, and the year is taken from there.

## Result
| KPI | 2022 | 2023 | Change |
|---|---|---|---|
| Ad spend | £369,546.80 | £294,779.50 | −20.2% |
| Revenue | £4,300,967.75 | £4,462,445.75 | +3.75% |
| Orders | 177,868 | 179,662 | +1.0% |
| ROAS | 11.64 | 15.14 | +30.1% |
| Cost per order | £2.08 | £1.64 | −21.0% |
| Overall CTR | 1.96% | 2.50% | +0.54 percentage points |

Spend fell by a fifth while revenue still grew. Budget moved away from Google (−40.3%) towards Meta, which had the highest CTR in 2023 (3.87%).

## What I learned
- Count distinct orders, because item rows are not orders.
- Never average ratios. Divide the totals instead.
- Check every number two ways before it goes on a dashboard.
- Be clear about percentage points versus percentage change.

## Files
- `/sql`: three BigQuery queries (spend and CTR by platform, revenue and orders, overall CTR)
- `/excel`: KPI check sheet matching every SQL result
- `/images`: dashboard screenshot (totals only)
