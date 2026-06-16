/* ============================================================
   FINANCIAL ANALYTICS DASHBOARD PROJECT
   SQL ANALYSIS QUERIES
   Author : K. Raghavendra
   Database : financial_analytics_dashboard
   ============================================================ */


/* ============================================================
   1. SELECT DATABASE
   ============================================================ */

USE financial_analytics_dashboard;


/* ============================================================
   2. DATASET OVERVIEW
   Purpose:
   Understand dataset size and structure
   ============================================================ */

-- Total number of records
SELECT COUNT(*) AS total_records
FROM financial_data;

-- View first 10 rows
SELECT *
FROM financial_data
LIMIT 10;

-- View all columns
DESCRIBE financial_data;


/* ============================================================
   3. GDP GROWTH ANALYSIS
   Purpose:
   Analyze economic growth performance
   ============================================================ */

-- Average GDP Growth
SELECT AVG(`GDP Growth (%)`) AS avg_gdp_growth
FROM financial_data;

-- GDP Growth by Year
SELECT
    `Year Test`,
    AVG(`GDP Growth (%)`) AS avg_gdp_growth
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;

-- Highest GDP Growth
SELECT MAX(`GDP Growth (%)`) AS highest_gdp_growth
FROM financial_data;

-- Lowest GDP Growth
SELECT MIN(`GDP Growth (%)`) AS lowest_gdp_growth
FROM financial_data;

-- Top 5 Years by GDP Growth
SELECT
    `Year Test`,
    AVG(`GDP Growth (%)`) AS avg_gdp_growth
FROM financial_data
GROUP BY `Year Test`
ORDER BY avg_gdp_growth DESC
LIMIT 5;


/* ============================================================
   4. INFLATION ANALYSIS
   Purpose:
   Understand inflation trends
   ============================================================ */

-- Average Inflation Rate
SELECT AVG(`Inflation Rate (%)`) AS avg_inflation
FROM financial_data;

-- Inflation Trend by Year
SELECT
    `Year Test`,
    AVG(`Inflation Rate (%)`) AS avg_inflation
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;

-- Highest Inflation Year
SELECT
    `Year Test`,
    AVG(`Inflation Rate (%)`) AS inflation_rate
FROM financial_data
GROUP BY `Year Test`
ORDER BY inflation_rate DESC
LIMIT 1;


/* ============================================================
   5. UNEMPLOYMENT ANALYSIS
   Purpose:
   Analyze labor market conditions
   ============================================================ */

-- Average Unemployment Rate
SELECT AVG(`Unemployment Rate (%)`) AS avg_unemployment
FROM financial_data;

-- Unemployment Trend by Year
SELECT
    `Year Test`,
    AVG(`Unemployment Rate (%)`) AS avg_unemployment
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;

-- Highest Unemployment Year
SELECT
    `Year Test`,
    AVG(`Unemployment Rate (%)`) AS unemployment_rate
FROM financial_data
GROUP BY `Year Test`
ORDER BY unemployment_rate DESC
LIMIT 1;


/* ============================================================
   6. INTEREST RATE ANALYSIS
   Purpose:
   Analyze borrowing and lending trends
   ============================================================ */

-- Average Interest Rate
SELECT AVG(`Interest Rate (%)`) AS avg_interest_rate
FROM financial_data;

-- Interest Rate Trend by Year
SELECT
    `Year Test`,
    AVG(`Interest Rate (%)`) AS avg_interest_rate
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   7. CONSUMER SPENDING ANALYSIS
   Purpose:
   Understand consumer purchasing behavior
   ============================================================ */

-- Average Consumer Spending
SELECT AVG(`Consumer Spending (Billion USD)`) AS avg_consumer_spending
FROM financial_data;

-- Consumer Spending by Year
SELECT
    `Year Test`,
    AVG(`Consumer Spending (Billion USD)`) AS avg_consumer_spending
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;

-- Highest Consumer Spending Year
SELECT
    `Year Test`,
    AVG(`Consumer Spending (Billion USD)`) AS spending
FROM financial_data
GROUP BY `Year Test`
ORDER BY spending DESC
LIMIT 1;


/* ============================================================
   8. CONSUMER CONFIDENCE ANALYSIS
   Purpose:
   Measure consumer optimism
   ============================================================ */

-- Average Consumer Confidence Index
SELECT AVG(`Consumer Confidence Index`) AS avg_confidence
FROM financial_data;

-- Consumer Confidence Trend
SELECT
    `Year Test`,
    AVG(`Consumer Confidence Index`) AS avg_confidence
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   9. GOLD PRICE ANALYSIS
   Purpose:
   Analyze precious metal market trends
   ============================================================ */

-- Average Gold Price
SELECT AVG(`Gold Price (USD per Ounce)`) AS avg_gold_price
FROM financial_data;

-- Gold Price Trend
SELECT
    `Year Test`,
    AVG(`Gold Price (USD per Ounce)`) AS avg_gold_price
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;

-- Highest Gold Price
SELECT MAX(`Gold Price (USD per Ounce)`) AS highest_gold_price
FROM financial_data;


/* ============================================================
   10. CRUDE OIL ANALYSIS
   Purpose:
   Analyze energy market trends
   ============================================================ */

-- Average Crude Oil Price
SELECT AVG(`Crude Oil Price (USD per Barrel)`) AS avg_crude_oil
FROM financial_data;

-- Crude Oil Trend
SELECT
    `Year Test`,
    AVG(`Crude Oil Price (USD per Barrel)`) AS avg_crude_oil
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   11. FOREX MARKET ANALYSIS
   Purpose:
   Analyze foreign exchange trends
   ============================================================ */

-- USD/EUR Trend
SELECT
    `Year Test`,
    AVG(`Forex USD/EUR`) AS avg_usd_eur
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;

-- USD/JPY Trend
SELECT
    `Year Test`,
    AVG(`Forex USD/JPY`) AS avg_usd_jpy
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   12. CORPORATE PROFITS ANALYSIS
   Purpose:
   Measure business profitability
   ============================================================ */

-- Average Corporate Profits
SELECT AVG(`Corporate Profits (Billion USD)`) AS avg_corporate_profit
FROM financial_data;

-- Corporate Profit Trend
SELECT
    `Year Test`,
    AVG(`Corporate Profits (Billion USD)`) AS avg_profit
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   13. RETAIL SALES ANALYSIS
   Purpose:
   Measure consumer market activity
   ============================================================ */

-- Average Retail Sales
SELECT AVG(`Retail Sales (Billion USD)`) AS avg_retail_sales
FROM financial_data;

-- Retail Sales Trend
SELECT
    `Year Test`,
    AVG(`Retail Sales (Billion USD)`) AS avg_sales
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   14. BANKRUPTCY ANALYSIS
   Purpose:
   Analyze business failure trends
   ============================================================ */

-- Average Bankruptcy Rate
SELECT AVG(`Bankruptcy Rate (%)`) AS avg_bankruptcy_rate
FROM financial_data;

-- Bankruptcy Trend
SELECT
    `Year Test`,
    AVG(`Bankruptcy Rate (%)`) AS avg_bankruptcy
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   15. MERGERS & ACQUISITIONS ANALYSIS
   Purpose:
   Analyze business expansion activities
   ============================================================ */

-- Average M&A Deals
SELECT AVG(`Mergers & Acquisitions Deals`) AS avg_ma_deals
FROM financial_data;

-- M&A Trend
SELECT
    `Year Test`,
    AVG(`Mergers & Acquisitions Deals`) AS avg_ma_deals
FROM financial_data
GROUP BY `Year Test`
ORDER BY `Year Test`;


/* ============================================================
   16. STOCK MARKET ANALYSIS
   Purpose:
   Analyze gain and loss distribution
   ============================================================ */

-- Gain vs Loss Days
SELECT
    `Price Direction`,
    COUNT(*) AS total_days
FROM financial_data
GROUP BY `Price Direction`;

-- Average Price Change
SELECT AVG(`Price Change`) AS avg_price_change
FROM financial_data;


/* ============================================================
   17. QUARTERLY ANALYSIS
   Purpose:
   Compare performance by quarter
   ============================================================ */

-- GDP by Quarter
SELECT
    Quarter,
    AVG(`GDP Growth (%)`) AS avg_gdp
FROM financial_data
GROUP BY Quarter;

-- Consumer Spending by Quarter
SELECT
    Quarter,
    AVG(`Consumer Spending (Billion USD)`) AS avg_spending
FROM financial_data
GROUP BY Quarter;


/* ============================================================
   18. BUSINESS INSIGHTS
   Purpose:
   Identify best and worst economic years
   ============================================================ */

-- Best Economic Year
SELECT
    `Year Test`,
    AVG(`GDP Growth (%)`) AS avg_gdp
FROM financial_data
GROUP BY `Year Test`
ORDER BY avg_gdp DESC
LIMIT 1;

-- Worst Economic Year
SELECT
    `Year Test`,
    AVG(`GDP Growth (%)`) AS avg_gdp
FROM financial_data
GROUP BY `Year Test`
ORDER BY avg_gdp ASC
LIMIT 1;


/* ============================================================
   END OF SQL ANALYSIS
   Total Queries: 30+
   ============================================================ */