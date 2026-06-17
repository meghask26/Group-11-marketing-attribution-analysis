import sqlite3
import pandas as pd

conn = sqlite3.connect("sql/marketing_attribution.db")

query = """
SELECT COUNT(*) AS total_rows
FROM web_analytics_data
"""

print(pd.read_sql(query, conn))

conn.close()