import pandas as pd
import sqlite3

# Load CSV
df = pd.read_csv("data/multi_touch_attribution_cleaned.csv")

# Connect to SQLite database
conn = sqlite3.connect("sql/marketing_attribution.db")

# Rename columns
df.columns = [
    "user_id",
    "timestamp",
    "channel",
    "campaign",
    "conversion"
]

# Import data
df.to_sql(
    "web_analytics_data",
    conn,
    if_exists="replace",
    index=False
)

print("Data imported successfully!")

conn.close()