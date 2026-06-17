import pandas as pd

df = pd.read_csv("data/multi_touch_attribution_cleaned.csv")

print("Row Count:", len(df))
print("\nData Types:")
print(df.dtypes)