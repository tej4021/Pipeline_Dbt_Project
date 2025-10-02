import sqlite3

DB_FILE = "my_dbt.sqlite"

# List of required tables to validate
REQUIRED_TABLES = [
    "Customers",
    "Subscriptions",
    "Invoicing",
    "Sales_tags",
    "Subscriptions"
]

def validate_data():
    conn = sqlite3.connect(DB_FILE)
    cursor = conn.cursor()

    for table in REQUIRED_TABLES:
        # Check if table exists
        cursor.execute("SELECT name FROM sqlite_master WHERE type='table' AND name=?", (table,))
        if not cursor.fetchone():
            conn.close()
            raise Exception(f"Table {table} is missing in SQLite!")

        # Check if table has rows
        cursor.execute(f"SELECT COUNT(*) FROM {table}")
        row_count = cursor.fetchone()[0]
        if row_count == 0:
            conn.close()
            raise Exception(f"Table {table} exists but is empty!")

        print(f"Table {table} exists with {row_count} rows.")

    conn.close()
    print("All required tables validated successfully.")


if __name__ == "__main__":
    try:
        validate_data()
    except Exception as e:
        print(str(e))
        exit(1)
