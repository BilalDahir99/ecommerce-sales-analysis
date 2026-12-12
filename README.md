# E-commerce Sales Analysis (Olist, Brazil)

SQL and Python analysis of ~100k real orders from [Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), a Brazilian marketplace (2016–2018). The goal: find what drives revenue and customer satisfaction, and turn the findings into business recommendations.

> 🚧 Work in progress: SQL analysis done, Python EDA notebook and dashboard next.

## Key findings so far

| Question | Finding |
|----------|---------|
| Does late delivery hurt reviews? | **Yes, strongly.** Late orders: avg score **2.57**, **54%** bad reviews (1–2★). On-time orders: **4.29**, only **9.2%** bad. |
| Do customers come back? | Only **3.0%** of 93k customers made a second order, so retention is the main growth opportunity. |
| Top categories by revenue | Health & beauty (R$1.23M), watches & gifts (R$1.17M), bed/bath/table (R$1.02M) |
| Where are the customers? | São Paulo state makes up **~37%** of revenue; shipping costs 14% of the item price in SP vs ~18–20% elsewhere. |

## Tech stack
Python · pandas · SQLite · SQL (CTEs, joins, aggregations) · matplotlib / seaborn

## How to run
```bash
python -m venv .venv
.venv\Scripts\activate          # Windows  (Linux/Mac: source .venv/bin/activate)
pip install -r requirements.txt

python src/download_data.py     # download dataset from Kaggle
python src/build_database.py    # load CSVs into data/olist.db
python src/run_queries.py       # run all SQL business questions
```

## Project structure
```
├── data/raw/          # CSV files (downloaded, not in git)
├── notebooks/         # Exploratory analysis
├── reports/figures/   # Charts
├── sql/               # Business questions answered in SQL
└── src/               # Download, database build and query scripts
```

## Roadmap
- [x] Data download and SQLite database
- [x] SQL analysis: revenue, categories, delivery, retention, geography
- [ ] EDA notebook with visualizations
- [ ] Cohort / RFM customer segmentation
- [ ] Interactive dashboard (Streamlit)
- [ ] Business recommendations summary
