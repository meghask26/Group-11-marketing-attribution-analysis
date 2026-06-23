import sqlite3

conn = sqlite3.connect("sql/marketing_attribution.db")

cursor = conn.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS crm_conversion_data (
    user_id INTEGER,
    conversion TEXT
)
""")

conn.commit()

print("crm_conversion_data table created")

conn.close()