import pandas as pd

# Load data
df = pd.read_csv("data/supply_chain_data.csv")

# Remove duplicates
df.drop_duplicates(inplace=True)

# Fill missing values
df.fillna(0, inplace=True)

# Convert date column
df["Order Date"] = pd.to_datetime(df["Order Date"])

# Reorder Alert
df["Reorder Alert"] = df["Stock Level"] <= df["Reorder Level"]

# Delay Status
df["Delay Status"] = df["Delivery Days"] > df["Lead Time Days"]

# Month
df["Month"] = df["Order Date"].dt.month_name()

# Inventory Turnover
df["Inventory Turnover"] = (
    df["Order Quantity"] / df["Stock Level"]
).round(2)

# Save cleaned file
df.to_csv("data/cleaned_supply_chain_data.csv", index=False)

print("Data cleaned successfully!")
print(df.head())