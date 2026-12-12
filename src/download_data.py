"""Download the Olist Brazilian E-commerce dataset from Kaggle into data/raw/.

Usage:
    python src/download_data.py
"""

import shutil
from pathlib import Path

import kagglehub

DATASET = "olistbr/brazilian-ecommerce"
RAW_DIR = Path(__file__).resolve().parents[1] / "data" / "raw"


def main() -> None:
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    cache_path = Path(kagglehub.dataset_download(DATASET))

    csv_files = sorted(cache_path.glob("*.csv"))
    if not csv_files:
        raise FileNotFoundError(f"No CSV files found in {cache_path}")

    for csv in csv_files:
        shutil.copy2(csv, RAW_DIR / csv.name)
        print(f"Copied {csv.name}")

    print(f"\n{len(csv_files)} files saved to {RAW_DIR}")


if __name__ == "__main__":
    main()
