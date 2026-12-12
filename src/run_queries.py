"""Run every query in sql/ against data/olist.db and print the results.

Usage:
    python src/run_queries.py            # all queries
    python src/run_queries.py 03         # only files starting with 03
"""

import sqlite3
import sys
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DB_PATH = ROOT / "data" / "olist.db"
SQL_DIR = ROOT / "sql"


def run_query(conn: sqlite3.Connection, sql_file: Path) -> pd.DataFrame:
    return pd.read_sql_query(sql_file.read_text(encoding="utf-8"), conn)


def main() -> None:
    prefix = sys.argv[1] if len(sys.argv) > 1 else ""
    pd.set_option("display.width", 120)

    with sqlite3.connect(DB_PATH) as conn:
        for sql_file in sorted(SQL_DIR.glob(f"{prefix}*.sql")):
            print(f"\n=== {sql_file.name} ===")
            print(run_query(conn, sql_file).to_string(index=False))


if __name__ == "__main__":
    main()
