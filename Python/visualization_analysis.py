# =====================================================
# Financial Analytics Dashboard Project
# Visualization Analysis using Python
# Author: Your Name
# =====================================================

# =====================================================
# 1. IMPORT REQUIRED LIBRARIES
# =====================================================

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns


# =====================================================
# 2. LOAD DATASET
# =====================================================

df = pd.read_csv("Dataset/financial_data_cleaned.csv")

# Convert Date column to datetime format
df["Date"] = pd.to_datetime(df["Date"], dayfirst=True)

print("Dataset Loaded Successfully")
print("Dataset Shape:", df.shape)


# =====================================================
# 3. GDP GROWTH TREND ANALYSIS
# Business Question:
# How did GDP Growth change over time?
# =====================================================

gdp_yearly = df.groupby("Year Test")["GDP Growth (%)"].mean()

plt.figure(figsize=(10, 5))
plt.plot(gdp_yearly.index, gdp_yearly.values)

plt.title("Average GDP Growth by Year")
plt.xlabel("Year")
plt.ylabel("GDP Growth (%)")
plt.grid(True)

plt.savefig("Screenshots/gdp_growth_trend.png")
plt.show()


# =====================================================
# 4. INFLATION TREND ANALYSIS
# Business Question:
# How did Inflation change over time?
# =====================================================

inflation_yearly = df.groupby("Year Test")["Inflation Rate (%)"].mean()

plt.figure(figsize=(10, 5))
plt.plot(inflation_yearly.index, inflation_yearly.values)

plt.title("Average Inflation Rate by Year")
plt.xlabel("Year")
plt.ylabel("Inflation Rate (%)")
plt.grid(True)

plt.savefig("Screenshots/inflation_trend.png")
plt.show()


# =====================================================
# 5. CONSUMER SPENDING TREND ANALYSIS
# Business Question:
# Is Consumer Spending increasing or decreasing?
# =====================================================

spending_yearly = df.groupby(
    "Year Test"
)["Consumer Spending (Billion USD)"].mean()

plt.figure(figsize=(10, 5))
plt.plot(spending_yearly.index, spending_yearly.values)

plt.title("Average Consumer Spending by Year")
plt.xlabel("Year")
plt.ylabel("Consumer Spending (Billion USD)")
plt.grid(True)

plt.savefig("Screenshots/consumer_spending_trend.png")
plt.show()


# =====================================================
# 6. GOLD PRICE TREND ANALYSIS
# Business Question:
# How have Gold Prices changed over time?
# =====================================================

gold_yearly = df.groupby(
    "Year Test"
)["Gold Price (USD per Ounce)"].mean()

plt.figure(figsize=(10, 5))
plt.plot(gold_yearly.index, gold_yearly.values)

plt.title("Average Gold Price by Year")
plt.xlabel("Year")
plt.ylabel("Gold Price (USD per Ounce)")
plt.grid(True)

plt.savefig("Screenshots/gold_price_trend.png")
plt.show()


# =====================================================
# 7. CORRELATION HEATMAP
# Business Question:
# Which financial and economic indicators
# are strongly related?
# =====================================================

numeric_df = df.select_dtypes(include=["int64", "float64"])

plt.figure(figsize=(14, 10))

sns.heatmap(
    numeric_df.corr(),
    annot=True,
    fmt=".2f",
    cmap="coolwarm"
)

plt.title("Financial Metrics Correlation Heatmap")

plt.savefig("Screenshots/correlation_heatmap.png")
plt.show()


# =====================================================
# END OF VISUALIZATION ANALYSIS
# =====================================================

print("All Visualizations Generated Successfully")