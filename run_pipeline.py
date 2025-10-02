import subprocess
import sys

def run_command(command, description):
    print(f"\n=== {description} ===")
    result = subprocess.run(command, shell=True)
    if result.returncode != 0:
        print(f"Error while running: {description}")
        sys.exit(result.returncode)

def main():
    # Step 1: Load data into SQLite
    run_command("python load_data.py", "Loading CSV data into SQLite")

    # Step 2: Validate data BEFORE transformations
    run_command("python validate_data.py", "Running data validation")

    # Step 3: Run dbt models (transformations)
    run_command("dbt run", "Running dbt transformations")

    print("\nPipeline completed successfully!")
    print("You can now open pipeline.db in SQLite/DB Browser and run validation queries from README.md.")

if __name__ == "__main__":
    main()
