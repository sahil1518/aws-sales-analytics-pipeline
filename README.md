# AWS End-to-End Sales Analytics Pipeline

## Problem Statement
Built a production-grade cloud data pipeline using AWS free tier services.
Sales data uploaded to S3 is automatically cataloged by Glue and queryable
via Athena — zero manual database setup needed.

## Architecture

CSV → AWS S3 → AWS Glue Crawler → AWS Athena → Power BI Dashboard
## Tech Stack
- AWS S3 — cloud storage (2.2MB file, free tier)
- AWS Glue — automatic schema detection and data catalog
- AWS Athena — serverless SQL query engine
- Python — data cleaning and encoding fixes
- Power BI — 3-page interactive dashboard connected live to Athena

## Dataset
Superstore Sales — 9,994 rows, 21 columns, 4 years (2014-2017)
Source: Kaggle Superstore Sales dataset

## Key Findings
1. Technology category has highest profit margin at 17.41%
2. Furniture has only 3.27% profit margin — needs pricing review
3. West region leads in both sales $611K and profit $101K
4. 3 products have negative profit — Canon, Cisco, GBC DocuBind
5. New York City and Los Angeles are top 2 cities by sales

## Pipeline Cost
Total cost: $0 — entirely within AWS free tier limits
- S3: 2.2MB used out of 5GB free
- Athena: ~50 queries run out of 1TB free per month
- Glue: 1 crawler run out of 1M free per month

## Project Structure
- notebooks/ — data cleaning Python notebook
- sql/ — Athena SQL queries
- powerbi/ — dashboard file
- screenshots/ — all dashboard pages

## Dashboard Screenshots
![Page 1](screenshots/01_pbi_page1.png)
![Page 2](screenshots/02_pbi_page2.png)
![Page 3](screenshots/03_pbi_page3.png)

## How to Reproduce
1. Create AWS account (free tier)
2. Create S3 bucket
3. Upload superstore_clean.csv to S3
4. Create Glue crawler pointing to S3 path
5. Run crawler — table auto-created in Glue catalog
6. Query via Athena
7. Connect Power BI via Athena ODBC driver
