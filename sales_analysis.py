
import pandas as pd

# Load sales dataset
df = pd.read_csv("sales_data_1000_records.csv")

print("RETAIL SALES DATA ANALYSIS")
print("=" * 40)

# Basic dataset information
print("\nDataset Shape:")
print(df.shape)

print("\nColumn Information:")
print(df.info())

# Total business performance
print("\nOVERALL BUSINESS PERFORMANCE")
print("Total Sales:", round(df["Sales_Amount"].sum(), 2))
print("Total Profit:", round(df["Profit"].sum(), 2))
print("Total Orders:", df["Order_ID"].nunique())
print("Total Quantity Sold:", df["Quantity"].sum())

# Category-wise sales
print("\nCATEGORY-WISE SALES")
print(df.groupby("Category")["Sales_Amount"].sum().round(2))

# Region-wise sales
print("\nREGION-WISE SALES")
print(df.groupby("Region")["Sales_Amount"].sum().round(2))

# Top 10 products
print("\nTOP 10 PRODUCTS")
print(
    df.groupby("Product")["Sales_Amount"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
    .round(2)
)

# Monthly sales
df["Order_Date"] = pd.to_datetime(df["Order_Date"])
df["Month"] = df["Order_Date"].dt.to_period("M")

print("\nMONTHLY SALES")
print(df.groupby("Month")["Sales_Amount"].sum().round(2))

# Export cleaned analysis dataset
df.to_csv("sales_analysis_output.csv", index=False)

print("\nAnalysis completed successfully!")
print("Output file: sales_analysis_output.csv")
