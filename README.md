# marketing-attribution-analysis
Data Analytics Project-marketing-attribution-analysis
SELECT *
FROM marketing_data
LIMIT 10;
Week 2: SQL Joins & Data Integration
Created PostgreSQL database (marketing_attribution_db)
Imported cleaned marketing attribution dataset
Created normalized tables:
touchpoints
conversions
customer_journey
Implemented SQL JOINs for data integration
Used ROW_NUMBER() window function to sequence customer journeys
Built:
First-Touch Attribution
Last-Touch Attribution
Linear Attribution Model
Created final attribution_results table for downstream analysis
