import pandas as pd

df = pd.read_csv("Dataset/financial_data_cleaned.csv")
df["Date"] = pd.to_datetime(df["Date"], dayfirst=True)
gdp_yearly = df.groupby("Year Test")["GDP Growth (%)"].mean()

print(gdp_yearly)

print("Shape:", df.shape)

print("\nColumns:")
print(df.columns.tolist())

print("\nInfo:")
print(df.info())
print("\nSummary Statistics:")
print(df.describe())
print(df["Date"].head())