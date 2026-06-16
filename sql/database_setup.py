import sqlite3

conn = sqlite3.connect("marketing_attribution.db")

print("Database created successfully!")

conn.close()