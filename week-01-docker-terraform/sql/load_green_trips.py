import pandas as pd
from sqlalchemy import create_engine

# 1. Read the parquet file
df = pd.read_parquet("data/green_tripdata_2025-11.parquet")

# 2. Connect to Postgres (inside Docker network via localhost:5433)
engine = create_engine("postgresql://postgres:postgres@localhost:5433/ny_taxi")

# 3. Load into Postgres as a table called green_trips
df.to_sql("green_trips", engine, if_exists="replace", index=False)

print("green_trips table loaded successfully!")
