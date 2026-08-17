import sqlite3
import pandas as pd

# Load the raw CSV
csv_path = "data/raw/WA_Fn-UseC_-Telco-Customer-Churn.csv"

df = pd.read_csv(csv_path)

# Connect to SQLite database
db_path = "data/telco_churn.db"
connection = sqlite3.connect(db_path)

# Load dataframe into SQLite
df.to_sql("customers", connection, if_exists="replace", index=False)

# Close connection
connection.close()

print("Database created successfully!")
print(f"Customers loaded: {len(df)}")