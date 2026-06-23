import sqlite3

conn = sqlite3.connect("sql/marketing_attribution.db")

cursor = conn.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS spend_data (
    campaign TEXT,
    channel TEXT,
    spend REAL
)
""")

conn.commit()

print("spend_data table created")

conn.close()