import os
import sqlite3
import pandas as pd

DB_FILE = "pipeline.db"
DATA_DIR = "data"

def load_csvs_to_sqlite():
    # Connect to SQLite
    conn = sqlite3.connect(DB_FILE)

    # Iterate CSVs in data/
    for file in os.listdir(DATA_DIR):
        if file.endswith(".csv"):
            table_name = os.path.splitext(file)[0]  # e.g. Customers.csv -> Customers
            file_path = os.path.join(DATA_DIR, file)
            print(f"Loading {file} into table {table_name}...")

            # Load CSV with pandas
            df = pd.read_csv(file_path)

            # Write to SQLite (replace if exists)
            df.to_sql(table_name, conn, if_exists="replace", index=False)

    conn.commit()
    conn.close()
    print(f"All CSVs loaded into {DB_FILE}")

if __name__ == "__main__":
    load_csvs_to_sqlite()
