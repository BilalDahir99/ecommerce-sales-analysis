"""Load the Olist CSV files into a SQLite database (data/olist.db).

Table names drop the 'olist_' prefix and '_dataset' suffix,
e.g. olist_orders_dataset.csv -> orders.

Usage:
    python src/build_database.py
"""

import sqlite3
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = ROOT / "data" / "raw"
DB_PATH = ROOT / "data" / "olist.db"

DATE_COLUMNS = {
    "orders": [
        "order_purchase_timestamp",
        "order_approved_at",
        "order_delivered_carrier_date",
        "order_delivered_customer_date",
        "order_estimated_delivery_date",
    ],
    "order_items": ["shipping_limit_date"],
    "order_reviews": ["review_creation_date", "review_answer_timestamp"],
}


def table_name(csv_path: Path) -> str:
    return csv_path.stem.removeprefix("olist_").removesuffix("_dataset")


def main() -> None:
    csv_files = sorted(RAW_DIR.glob("*.csv"))
    if not csv_files:
        raise FileNotFoundError("No CSVs in data/raw. Run src/download_data.py first.")

    DB_PATH.unlink(missing_ok=True)
    with sqlite3.connect(DB_PATH) as conn:
        for csv in csv_files:
            name = table_name(csv)
            df = pd.read_csv(csv, parse_dates=DATE_COLUMNS.get(name, []))
            df.to_sql(name, conn, index=False)
            print(f"{name:<35} {len(df):>9,} rows")

    print(f"\nDatabase saved to {DB_PATH}")


if __name__ == "__main__":
    main()
